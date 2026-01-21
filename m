From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Wed, 21 Jan 2026 15:14:55 +0000
Message-ID: <481927.rc2713026137@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2713026137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/pdfding/e2e.nix b/nixos/tests/web-apps/pdfding/e2e.nix
> @@ -0,0 +1,87 @@
> [...]
> +      ];
> +      services.xserver.enable = true;
> +      test-support.displayManager.auto.user = "alice";
> +      virtualisation.memorySize = lib.mkForce 8192;
> +      environment.systemPackages = with pkgs; [
> +        lf
> +        btop
> +        sysz

```suggestion
        htop
```
we don't need developer specific things here.
