From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npq: init at 3.19.6
Date: Wed, 12 Aug 2026 13:29:29 +0000
Message-ID: <527855.rc3766833009@nixpkgs.nixlore.dev>
In-Reply-To: <527855.patch.9855777f8683@nixpkgs.nixlore.dev>
References: <527855@nixpkgs.nixlore.dev> <527855.patch.9855777f8683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527855#discussion_r3766833009
X-GitHub-Login: SuperSandro2000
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

Maybe I visited this and than continue to browse from here ... whatever
