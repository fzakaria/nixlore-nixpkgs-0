From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Tue, 03 Mar 2026 20:40:17 +0000
Message-ID: <492249.rc2880373796@nixpkgs.nixlore.dev>
In-Reply-To: <492249@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#discussion_r2880373796
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/picoclaw.nix b/nixos/modules/services/misc/picoclaw.nix
> @@ -0,0 +1,192 @@
> [...]
> +      description = "User account under which picoclaw runs.";
> +    };
> +
> +    group = lib.mkOption {
> +      type = lib.types.str;
> +      default = "picoclaw";
> +      description = "Group under which picoclaw runs.";
> +    };

Have you tried to check if using `DynamicUser` from systemd would be a viable option ?
