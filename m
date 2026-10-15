From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinchflat-ngx: init at 2026.10.15
Date: Thu, 15 Oct 2026 17:00:41 +0000
Message-ID: <573009.rc4285920087@nixpkgs.nixlore.dev>
In-Reply-To: <573009.patch.2a20171d212a@nixpkgs.nixlore.dev>
References: <573009@nixpkgs.nixlore.dev> <573009.patch.2a20171d212a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573009#discussion_r4285920087
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    inherit src version;
> +    hash = "sha256-d17sRyIFkHRhzwofqvIicYb7uh4govbndV7owBLnLnU=";
> +  };
> +  removeCookie = false;
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${src}/assets/yarn.lock";
> +    sha256 = "sha256-G1y07SHtLHbwvP/Gds8ew799t1+FpO4+yBJ+Xin72co=";

nit:
```suggestion
    hash = "sha256-G1y07SHtLHbwvP/Gds8ew799t1+FpO4+yBJ+Xin72co=";
```
