From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Tue, 02 Dec 2025 20:53:58 +0000
Message-ID: <466666.rc2582746752@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2577384492@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2577384492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2582746752
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -441,7 +446,10 @@ in
>      systemd.services.incus-startup = lib.mkIf cfg.softDaemonRestart {
>        description = "Incus Instances Startup/Shutdown";
>  
> -      inherit environment;
> +      inherit
> +        environment
> +        path

See above.
