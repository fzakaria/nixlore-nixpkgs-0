From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 10:03:53 +0000
Message-ID: <573086.rc4269392807@nixpkgs.nixlore.dev>
In-Reply-To: <573086.rc4266641918@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.rc4266641918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4269392807
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/somewm.nix b/nixos/modules/programs/wayland/somewm.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      {
> +        environment.systemPackages = [
> +          cfg.package
> +          pkgs.foot

removed, the module no longer installs `foot`
