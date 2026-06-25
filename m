From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:13:59 +0000
Message-ID: <535307.rc3475900505@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475900505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freescout/upgrade.nix b/nixos/tests/freescout/upgrade.nix
> @@ -0,0 +1,98 @@
> [...]
> +  freescoutDomain = "freescout.local";
> +
> +  oldFreescoutVersion = pkgs.freescout.overrideAttrs (oa: rec {
> +    version = "1.8.220";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "freescout-help-desk";
> +      repo = "freescout";
> +      rev = version;

This would than also need to use tag
