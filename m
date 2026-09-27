From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sun, 27 Sep 2026 19:34:09 +0000
Message-ID: <550245.rc4116649283@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3824773818@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3824773818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r4116649283
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -41,13 +57,42 @@ in
> [...]
> +      default = false;
> +      description = "Unconditionally only run the remote build server";
> +    };
> +
> +    remoteBuildAddress = mkOption {
> +      type = types.str;
> +      default = "localhost";
> +      description = "Address of the remote build server";

I think you only changed `address` and not `remoteBuildAddress` 😅
I believe we want to change both
