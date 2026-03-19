From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Thu, 19 Mar 2026 11:01:57 +0000
Message-ID: <501176.rc2959289153@nixpkgs.nixlore.dev>
In-Reply-To: <501176.patch.0ecfaffed1fe@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev> <501176.patch.0ecfaffed1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#discussion_r2959289153
X-GitHub-Login: ghost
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

```suggestion
```
no need
