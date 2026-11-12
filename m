From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/bootvine: init NixOS module
Date: Thu, 12 Nov 2026 08:07:23 +0000
Message-ID: <586741.rc4547849049@nixpkgs.nixlore.dev>
In-Reply-To: <586741.rc4547834500@nixpkgs.nixlore.dev>
References: <586741@nixpkgs.nixlore.dev> <586741.rc4547834500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586741#discussion_r4547849049
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/bootvine.nix b/nixos/modules/services/system/bootvine.nix
> @@ -0,0 +1,134 @@
> [...]
> +      bootvine-shutdown = {
> +        description = "Live dependency tree of shutdown jobs";
> +        wantedBy = [ "shutdown.target" ];
> +        after = [
> +          "bootvine.service"
> +          "display-manager.service"
> +        ];
> +        unitConfig.DefaultDependencies = false;

Oh it was merged 😂
