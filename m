From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.qemu-user
Date: Sat, 14 Mar 2026 17:09:36 +0000
Message-ID: <464805.c4060904231@nixpkgs.nixlore.dev>
In-Reply-To: <464805@nixpkgs.nixlore.dev>
References: <464805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464805#issuecomment-4060904231
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to:
 
- #377253

So probably
 
- #376394

which brought in gnutls. I'm just gonna disable it for `userOnly`.
