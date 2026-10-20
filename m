From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 17:57:27 +0000
Message-ID: <552820.rc4328376081@nixpkgs.nixlore.dev>
In-Reply-To: <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4328376081
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      # Note the explicit .out: libva's default output is `dev`, so a bare
> +      # `libva` here installs headers and no libva.so.2, and the probe fails
> +      # exactly as it would have with nothing listed at all.
> +      #
> +      # libva's compiled-in driver search path is /run/opengl-driver/lib/dri,
> +      # which the FHS environment already bind-mounts from the host, so the
> +      # VA-API backend itself (mesa, intel-media-driver, nvidia-vaapi-driver,
> +      # ...) comes from the host graphics stack and must not be pulled in here.

```suggestion
```
