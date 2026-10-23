From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 12.2.3 -> 12.3.0
Date: Fri, 23 Oct 2026 19:50:51 +0000
Message-ID: <577623.rc4363635019@nixpkgs.nixlore.dev>
In-Reply-To: <577623.patch.52032cdb9420@nixpkgs.nixlore.dev>
References: <577623@nixpkgs.nixlore.dev> <577623.patch.52032cdb9420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577623#discussion_r4363635019
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -62,6 +62,7 @@ buildPythonPackage rec {
>      aioquic_1_2
>      argon2-cffi
>      asgiref
> +    backports-zstd

This should be conditional? Only on python < 3.14.
