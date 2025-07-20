From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic
Date: Sun, 20 Jul 2025 01:33:01 +0000
Message-ID: <426410.c3092681396@nixpkgs.nixlore.dev>
In-Reply-To: <426410@nixpkgs.nixlore.dev>
References: <426410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426410#issuecomment-3092681396
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.nixVersions.nix_2_29` does build. Not sure if this is worth fixing for the 2.28 monolithic packaging then, but PRs welcome.
The real error was that the `man` output was not created by the builder.
- https://github.com/NixOS/nix/issues/13509
