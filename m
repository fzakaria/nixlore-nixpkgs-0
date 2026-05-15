From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Fri, 15 May 2026 19:56:29 +0000
Message-ID: <520142.rc3250661003@nixpkgs.nixlore.dev>
In-Reply-To: <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev> <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#discussion_r3250661003
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quota-tracker/package.nix b/pkgs/by-name/qu/quota-tracker/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    repo = "quota-tracker";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-epgQQNKfirPfQFLBFXHFTv8L0fDU3/nwaARfc9z0Z9k=";
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  build-system = with python314Packages; [

and here etc etc
