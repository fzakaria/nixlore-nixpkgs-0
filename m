From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 09:46:02 +0000
Message-ID: <487363.rc2781644561@nixpkgs.nixlore.dev>
In-Reply-To: <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.patch.12d4df91bdfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2781644561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>      repo = "yosys";
>      tag = "v${finalAttrs.version}";
>      hash = "sha256-FzvdjdAURB5iCkGwsYY6A2wP/Je/IW4AOd4kVOEOeVc=";
> -    fetchSubmodules = true;
> +    fetchSubmodules = false;

Just remove it. `false` is the default.
