From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/voxinput: init at 1.0.0
Date: Tue, 06 Jan 2026 17:18:48 +0000
Message-ID: <475019.rc2665662733@nixpkgs.nixlore.dev>
In-Reply-To: <475019.rc2664923771@nixpkgs.nixlore.dev>
References: <475019@nixpkgs.nixlore.dev> <475019.rc2664923771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475019#discussion_r2665662733
X-GitHub-Login: richiejp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/voxinput.nix b/nixos/modules/services/accessibility/voxinput.nix
> @@ -0,0 +1,145 @@
> [...]
> +        VOXINPUT_LANG = cfg.lang;
> +      }
> +      // optionalAttrs (cfg.captureDevice != null) {
> +        VOXINPUT_CAPTURE_DEVICE = cfg.captureDevice;
> +      }
> +      // optionalAttrs (cfg.outputFile != null) {
> +        VOXINPUT_OUTPUT_FILE = toString cfg.outputFile;
> +      };

Yes, that is nice! Also I will remove the CLI parameters here and create env vars for them upstream.
