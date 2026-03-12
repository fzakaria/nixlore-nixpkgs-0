From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.battery-state-card: init at 3.3.0
Date: Thu, 12 Mar 2026 02:00:20 +0000
Message-ID: <497017.rc2921840516@nixpkgs.nixlore.dev>
In-Reply-To: <497017.patch.0e8017c907b5@nixpkgs.nixlore.dev>
References: <497017@nixpkgs.nixlore.dev> <497017.patch.0e8017c907b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497017#discussion_r2921840516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/battery-state-card/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "maxwroc";
> +    repo = "battery-state-card";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-/oFW80zCp4vnRc3ZKVJtvNH11UPrdustFDktZdnFiQM=";
> +  };
> +
> +  postUnpack = ''
> +    # prevent @electron/get trying to download electron from GitHub

The usual environment variable doesn't work?
