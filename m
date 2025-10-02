From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch from --replace to --replace-fail
Date: Thu, 02 Oct 2025 21:25:13 +0000
Message-ID: <448078.rc2400105612@nixpkgs.nixlore.dev>
In-Reply-To: <448078.patch.b88bb726ced7@nixpkgs.nixlore.dev>
References: <448078@nixpkgs.nixlore.dev> <448078.patch.b88bb726ced7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448078#discussion_r2400105612
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
> @@ -46,14 +46,14 @@ stdenv.mkDerivation rec {
>          scripts/common/impl/report_duplicates.awk; do
>  
>          substituteInPlace $awks \
> -              --replace /usr/bin/awk ${gawk}/bin/awk
> +              --replace-fail /usr/bin/awk ${gawk}/bin/awk

Same for the ones in this file
