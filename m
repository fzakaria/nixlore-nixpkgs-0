From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My program still stuck at 0% after all the work and here's why (NixOs)
Date: Mon, 21 Jul 2025 11:30:23 +0000
Message-ID: <427078.c3096306291@nixpkgs.nixlore.dev>
In-Reply-To: <427078@nixpkgs.nixlore.dev>
References: <427078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427078#issuecomment-3096306291
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably, Mint version doesn't need LD_LIBRARY_PATH at all? 

But yeah, this should be run under `strace` to figure out what goes wrong.
