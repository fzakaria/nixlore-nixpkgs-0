From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 14 Jan 2026 23:04:17 +0000
Message-ID: <473776.rc2692379832@nixpkgs.nixlore.dev>
In-Reply-To: <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2692379832
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/package.nix b/pkgs/by-name/au/audiosource/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "audiosource";
> +  version = "1.4";
> +
> +  passthru.apk = fetchurl {
> +    url = "https://github.com/gdzx/audiosource/releases/download/v${finalAttrs.version}/audiosource.apk";
> +    hash = "sha256-vDIF+NZ3JgTT67Dem4qeajWsA5m/MFt2nRDpWUqC9aU=";
> +  };

This should go at the bottom, right before `meta`.
