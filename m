From: "manfredmacx" <manfredmacx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Tue, 03 Mar 2026 21:50:05 +0000
Message-ID: <492249.rc2880661894@nixpkgs.nixlore.dev>
In-Reply-To: <492249.rc2880373796@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev> <492249.rc2880373796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#discussion_r2880661894
X-GitHub-Login: manfredmacx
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

It has a config option to disable restrictToWorkspace where it can change any file it has write access to.
