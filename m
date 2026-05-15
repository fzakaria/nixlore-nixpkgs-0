From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Fri, 15 May 2026 19:45:05 +0000
Message-ID: <520142.rc3250605733@nixpkgs.nixlore.dev>
In-Reply-To: <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
References: <520142@nixpkgs.nixlore.dev> <520142.patch.902d10dd5229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142#discussion_r3250605733
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quota-tracker/package.nix b/pkgs/by-name/qu/quota-tracker/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  __structuredAttrs = true;
> +
> +  build-system = with python314Packages; [
> +    setuptools
> +    wheel
> +  ];
> +

maybe a strictDeps = true; ? compiles fine with it as far as i can tell, just to make sure everything is where it should be for maintenance purposes (doesnt have to be here i just threw it in an empty line)
