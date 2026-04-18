From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] daed: 1.0.0 -> 1.27.0, add nixos module and test
Date: Sat, 18 Apr 2026 19:09:20 +0000
Message-ID: <510895.rc3105681075@nixpkgs.nixlore.dev>
In-Reply-To: <510895.rc3105503369@nixpkgs.nixlore.dev>
References: <510895@nixpkgs.nixlore.dev> <510895.rc3105503369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510895#discussion_r3105681075
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/daed.nix b/nixos/modules/services/networking/daed.nix
> @@ -0,0 +1,159 @@
> [...]
> +      name = "daed-assets";
> +      inherit paths;
> +    };
> +in
> +{
> +  options = {
> +    services.daed = {
> +      enable = mkEnableOption "daed, a modern web dashboard for dae";

@ccicnce113424 The trailing `.` should be removed; that was my mistake.
