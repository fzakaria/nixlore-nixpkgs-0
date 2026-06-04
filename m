From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 04 Jun 2026 16:34:02 +0000
Message-ID: <527753.rc3357505281@nixpkgs.nixlore.dev>
In-Reply-To: <527753.rc3352296356@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.rc3352296356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3357505281
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/package.nix b/pkgs/by-name/in/installIconsHook/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  iconConvTools,
> +}:
> +makeSetupHook {
> +  name = "install-icons-hook";
> +  propagatedBuildInputs = [
> +    iconConvTools
> +  ];
> +  __structuredAttrs = true;

almost all hooks have them!
