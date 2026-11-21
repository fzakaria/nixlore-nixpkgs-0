From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Sat, 21 Nov 2026 11:07:30 +0000
Message-ID: <590580.rc4652152422@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4652152422
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  cargoHash = "sha256-gQKJPoZdV9XtFHbove8NXZEGdwaJQDVeZfrgtYd2iIA=";
> +
> +  # Build only the shipped binaries; `xtask` is dev-only tooling.
> +  cargoBuildFlags = [
> +    "--bin"
> +    "codediff"
> +    "--bin"
> +    "codediff-watcher"

I am not sure what to do with https://github.com/NixOS/nixpkgs/pull/590782 now, ideally we would have that in a single PR
