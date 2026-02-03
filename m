From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Tue, 03 Feb 2026 13:54:28 +0000
Message-ID: <482166.rc2759209614@nixpkgs.nixlore.dev>
In-Reply-To: <482166.r3745418082@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev> <482166.r3745418082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#discussion_r2759209614
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr.nix b/nixos/modules/services/misc/tdarr.nix
> @@ -0,0 +1,419 @@
> [...]
> +                    openBrowser = false;
> +                    auth = cfg.server.auth.enable;
> +                    authSecretKey = cfg.server.auth.secretKey;
> +                    maxLogSizeMB = cfg.server.maxLogSizeMB;
> +                    allowUnmappedNodes = cfg.server.allowUnmappedNodes;
> +                    cronPluginUpdate = cfg.server.cronPluginUpdate;
> +                  }
> +                  // cfg.extraServerConfig

```suggestion
```

This config option isn't defined. I'm guessing you removed it in the writing process. This breaks the module evaluation.
