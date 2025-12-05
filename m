From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Fri, 05 Dec 2025 09:07:22 +0000
Message-ID: <465963.rc2591932476@nixpkgs.nixlore.dev>
In-Reply-To: <465963.patch.37c2fd709729@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.patch.37c2fd709729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2591932476
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
> +    makeWrapper
> +    jq

Nit: sort
