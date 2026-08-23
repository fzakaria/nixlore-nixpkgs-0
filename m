From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Sun, 23 Aug 2026 09:15:24 +0000
Message-ID: <548837.rc3838153116@nixpkgs.nixlore.dev>
In-Reply-To: <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.patch.18f6da582b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3838153116
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sstorytime.nix b/nixos/modules/services/web-apps/sstorytime.nix
> @@ -0,0 +1,283 @@
> [...]
> +      defaultText = lib.literalExpression "sstorytime-run (systemd-run wrapper)";
> +      description = ''
> +        Runs tools in a transient unit with the same user, state directory,
> +        and environment as {option}`systemd.services.sstorytime`.
> +        Example: {command}`sstorytime-run N4L -u notes.n4l`.
> +      '';
> +    };
> +  };

can `visible = false` be set like `programs.firefox.finalPackage`?
