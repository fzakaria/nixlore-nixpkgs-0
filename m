From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Sun, 22 Nov 2026 12:21:45 +0000
Message-ID: <590580.rc4658068927@nixpkgs.nixlore.dev>
In-Reply-To: <590580.rc4652152422@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.rc4652152422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4658068927
X-GitHub-Login: FirelightFlagboy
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

Originally, I make the PR for the same reason has @Moraxyc.

I'm just tempted to close this PR since #590782 solve the same issue
