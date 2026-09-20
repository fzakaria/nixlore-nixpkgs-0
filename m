From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spade: change upstream to codeberg
Date: Sun, 20 Sep 2026 01:59:28 +0000
Message-ID: <564912.rc4055691305@nixpkgs.nixlore.dev>
In-Reply-To: <564912.rc4055430051@nixpkgs.nixlore.dev>
References: <564912@nixpkgs.nixlore.dev> <564912.rc4055430051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564912#discussion_r4055691305
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
> @@ -75,8 +75,8 @@ rustPlatform.buildRustPackage rec {
>  
>    meta = {
>      description = "Better hardware description language";
> -    homepage = "https://gitlab.com/spade-lang/spade";
> -    changelog = "https://gitlab.com/spade-lang/spade/-/blob/${src.rev}/CHANGELOG.md";
> +    homepage = "https://codeberg/spade-lang/spade";
> +    changelog = "https://codeberg.org/spade-lang/spade/src/branch/main/CHANGELOG.md";

personal preference
