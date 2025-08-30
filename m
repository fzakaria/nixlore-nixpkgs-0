From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 02.02.00.85 > 02.02.01.60
Date: Sat, 30 Aug 2025 08:06:38 +0000
Message-ID: <438521.rc2311846119@nixpkgs.nixlore.dev>
In-Reply-To: <438521.patch.638b51e79b5a@nixpkgs.nixlore.dev>
References: <438521@nixpkgs.nixlore.dev> <438521.patch.638b51e79b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438521#discussion_r2311846119
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
> @@ -56,13 +56,13 @@ let
>  in
>  stdenv.mkDerivation rec {

Maybe switch to `finalAttrs`?
