From: "axunes" <axunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Thu, 19 Mar 2026 12:40:50 +0000
Message-ID: <501176.rc2959783382@nixpkgs.nixlore.dev>
In-Reply-To: <501176.rc2959289153@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev> <501176.rc2959289153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#discussion_r2959783382
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quake-shareware/package.nix b/pkgs/by-name/qu/quake-shareware/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +        free = false;
> +        redistributable = true;
> +      };
> +    };
> +
> +    nativeBuildInputs = [ libarchive ];
> +
> +    outputHash = "sha256-NanFXl5aKEoVmtKmLg6N7yPYKVYf4vVOtALbwKmpRq8=";

the rationale is that it's a file that hasn't changed in 30 years so it should never need to be rebuilt, and so if somehow the output were to change, we would know
