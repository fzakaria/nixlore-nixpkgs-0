From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preload: Not doing anything?
Date: Sat, 29 Nov 2025 23:03:06 +0000
Message-ID: <465407.c3592009073@nixpkgs.nixlore.dev>
In-Reply-To: <465407@nixpkgs.nixlore.dev>
References: <465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465407#issuecomment-3592009073
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@httpdev for exact number you will need some benchmarking. However ram is still faster than ssd, but the difference is far less than hdd.

For me mostly Firefox startup times did get faster, however I did use some cheap slow ssd back then.
Also it is questionable if it's really worth it, since you lose some performance when stuff gets preload and only get shorter startup time (once the program is loaded there is no difference).

@eclairevoyant Thx for creating the removal PR.
