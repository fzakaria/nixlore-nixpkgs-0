From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Fri, 13 Feb 2026 10:26:20 +0000
Message-ID: <489889.rc2803482381@nixpkgs.nixlore.dev>
In-Reply-To: <489889.patch.f18d5e393695@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev> <489889.patch.f18d5e393695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#discussion_r2803482381
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -6,9 +6,14 @@
> [...]
> +{
> +  config,
> +  lib,
> +  ...
> +}@args:
>  
>  let
> +  docPrefix = args.docPrefix or "";

Not happy about all the `docPrefix`, but it works if someone has a better idea please let me know.
