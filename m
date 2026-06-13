From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoa-archive: init at 0.1.0
Date: Sat, 13 Jun 2026 18:59:18 +0000
Message-ID: <531392.rc3408440757@nixpkgs.nixlore.dev>
In-Reply-To: <531392.patch.ca256ddcb8ff@nixpkgs.nixlore.dev>
References: <531392@nixpkgs.nixlore.dev> <531392.patch.ca256ddcb8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531392#discussion_r3408440757
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocoa-archive/package.nix b/pkgs/by-name/co/cocoa-archive/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.1.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-4QoGeW3Pk1NNZtD1o00xzp2RZBFiaX+iLW2PhPa6SL4=";
> +  };

fetchFromGitHub is preferred in nixpkgs :)
