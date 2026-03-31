From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix builds cannot be done as an unpriviliged user within NixOS tests
Date: Tue, 31 Mar 2026 15:40:28 +0000
Message-ID: <505137.c4163584872@nixpkgs.nixlore.dev>
In-Reply-To: <505137@nixpkgs.nixlore.dev>
References: <505137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505137#issuecomment-4163584872
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't ring a bell.
The nix setup inside is supposed to be pretty straightforward. Most of the weirdness is around `/nix/store` mounting and the fact of being offline, not `nix` command behavior.
