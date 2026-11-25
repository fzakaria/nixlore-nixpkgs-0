From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anylinuxfs: init at 0.21.1
Date: Wed, 25 Nov 2026 01:50:08 +0000
Message-ID: <592482.rc4689140929@nixpkgs.nixlore.dev>
In-Reply-To: <592482.rc4679811064@nixpkgs.nixlore.dev>
References: <592482@nixpkgs.nixlore.dev> <592482.rc4679811064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592482#discussion_r4689140929
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anylinuxfs/package.nix b/pkgs/by-name/an/anylinuxfs/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +      vmrunner-sys
> +      ;
> +  };
> +
> +  meta = {
> +    description = "Mount any Linux-supported filesystem read/write on macOS using NFS and a microVM";
> +    homepage = "https://github.com/nohajc/anylinuxfs";
> +    changelog = "https://github.com/nohajc/anylinuxfs/releases/tag/v${finalAttrs.version}";

Update: Merged rev into version since since they're the same Git tag
