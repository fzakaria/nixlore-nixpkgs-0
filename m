From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] motioneye: init at 0.43.1
Date: Sun, 22 Mar 2026 22:38:07 +0000
Message-ID: <502230.rc2972205848@nixpkgs.nixlore.dev>
In-Reply-To: <502230.patch.0283946b3678@nixpkgs.nixlore.dev>
References: <502230@nixpkgs.nixlore.dev> <502230.patch.0283946b3678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502230#discussion_r2972205848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/motioneye.nix b/nixos/modules/services/video/motioneye.nix
> @@ -0,0 +1,104 @@
> [...]
> +        isSystemUser = true;
> +
> +        # allow v4l access
> +        extraGroups = [ "video" ];
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [

Use the new settings option
