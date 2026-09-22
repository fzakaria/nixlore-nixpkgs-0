From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmcl: init at 0.5.1
Date: Tue, 22 Sep 2026 21:47:50 +0000
Message-ID: <565655.rc4076859517@nixpkgs.nixlore.dev>
In-Reply-To: <565655.rc4076841854@nixpkgs.nixlore.dev>
References: <565655@nixpkgs.nixlore.dev> <565655.rc4076841854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565655#discussion_r4076859517
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmcl/package.nix b/pkgs/by-name/rm/rmcl/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  vulkan-loader,
> +  wayland,
> +  xrandr,
> +
> +  # `javac`/`jar` build the embedded shim jar; `java` launches Minecraft.
> +  # rmcl resolves the JVM at runtime from JAVA_HOME, then `java` on PATH, and
> +  # instances may override it per-instance via `java-path` in rmcl's config.
> +  javaJdk ? jdk25,

ref: pkgs/by-name/pr/prismlauncher/package.nix
