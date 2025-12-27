From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad-unstable: add bin for cli usage on darwin
Date: Sat, 27 Dec 2025 18:18:40 +0000
Message-ID: <474605.rc2649262511@nixpkgs.nixlore.dev>
In-Reply-To: <474605.rc2649257726@nixpkgs.nixlore.dev>
References: <474605@nixpkgs.nixlore.dev> <474605.rc2649257726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474605#discussion_r2649262511
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -157,6 +157,8 @@ clangStdenv.mkDerivation rec {
>      mkdir $out/Applications
>      mv $out/bin/*.app $out/Applications
>      rmdir $out/bin
> +    mkdir $out/bin

idk what else is in bin that we probably dont want to have, changed it tho
