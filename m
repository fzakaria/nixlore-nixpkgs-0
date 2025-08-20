From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {titanion,torus-trooper,tumiki-fighters}: use LDC
Date: Wed, 20 Aug 2025 12:38:15 +0000
Message-ID: <435252.rc2288033818@nixpkgs.nixlore.dev>
In-Reply-To: <435252.patch.8983a983a03b@nixpkgs.nixlore.dev>
References: <435252@nixpkgs.nixlore.dev> <435252.patch.8983a983a03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435252#discussion_r2288033818
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/titanion/package.nix b/pkgs/by-name/ti/titanion/package.nix
> @@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (debianPatch "makefile.patch" "sha256-g0jDPmc0SWXkTLhiczeTse/WGCtgMUsbyPNZzwK3U+o=")
>      (debianPatch "dlang_v2.patch" "sha256-tfTAAKlPFSjbfAK1EjeB3unj9tbMlNaajJ+VVSMMiYw=")
>      (debianPatch "gdc-8.patch" "sha256-BxkPfSEymq7TDA+yjJHaYsjtGr0Tuu1/sWLwRBAMga4=")
> +    (debianPatch "gcc12.patch" "sha256-Kqmb6hRn6lAHLJMoZ5nGCmHcqfbTUIDq5ahALI2f4a4=")

Great work by the Debian maintainers here!
