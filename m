From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Mon, 10 Aug 2026 22:16:22 +0000
Message-ID: <542085.rc3753817228@nixpkgs.nixlore.dev>
In-Reply-To: <542085.patch.90f018f31dd6@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev> <542085.patch.90f018f31dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#discussion_r3753817228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu7.nix b/nixos/modules/hardware/video/webcam/ipu7.nix
> @@ -0,0 +1,84 @@
> [...]
> +      enable = mkDefault true;
> +
> +      cardLabel = mkDefault "Intel MIPI Camera";
> +
> +      extraPackages =
> +        with pkgs.gst_all_1;
> +        [ ]
> +        ++ optional (cfg.platform == "ipu7x") icamerasrc-ipu7x

```suggestion
        optional (cfg.platform == "ipu7x") icamerasrc-ipu7x
```
