From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Sat, 27 Dec 2025 16:03:04 +0000
Message-ID: <472934.rc2649203698@nixpkgs.nixlore.dev>
In-Reply-To: <472934.patch.f0f48f018dc4@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev> <472934.patch.f0f48f018dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#discussion_r2649203698
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qui.nix b/nixos/modules/services/torrent/qui.nix
> @@ -0,0 +1,122 @@
> [...]
> +      openFirewall = mkOption {
> +        type = bool;
> +        default = false;
> +        description = "Open ports in the firewall for qui.";
> +      };
> +
> +      secretFile = mkOption {
> +        type = path;

```suggestion
        type = path;
        example = "/etc/secrets/qui.txt";
```

Example would be nice
