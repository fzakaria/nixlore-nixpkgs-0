From: "Kynson" <Kynson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npq: init at 3.19.6
Date: Thu, 13 Aug 2026 01:29:30 +0000
Message-ID: <527855.rc3771667542@nixpkgs.nixlore.dev>
In-Reply-To: <527855.rc3766833009@nixpkgs.nixlore.dev>
References: <527855@nixpkgs.nixlore.dev> <527855.rc3766833009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527855#discussion_r3771667542
X-GitHub-Login: Kynson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npq/package.nix b/pkgs/by-name/np/npq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "npq";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-UCxo43RAJNH/60gDX99BPSCchvTb2wAJNcMXbQkROII=";
> +  };
> +
> +  topPackagesFile = fetchurl {
> +    # Note: There is only one tag called `latest`. Therefore, it cannot be pinned to a specific version.
> +    url = "https://github.com/lirantal/npm-rank/releases/download/latest/list-package-names.json";

It's okay, no worries. Thanks again for the review.
