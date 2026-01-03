From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Sat, 03 Jan 2026 14:11:38 +0000
Message-ID: <476593.rc2658943060@nixpkgs.nixlore.dev>
In-Reply-To: <476593@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2658943060
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cygwin/cygwin-system.nix b/nixos/maintainers/scripts/cygwin/cygwin-system.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +    nixpkgs.buildPlatform = lib.mkDefault builtins.currentSystem;
> +    nixpkgs.hostPlatform = lib.mkDefault "x86_64-cygwin";
> +
> +    nix = {
> +      enable = true;
> +      useSandbox = false;
> +      settings.experimental-features = [

These settings are arbitrary and shouldn't really be here
