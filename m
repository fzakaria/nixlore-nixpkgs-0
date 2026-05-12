From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: init at 0.5.0
Date: Tue, 12 May 2026 08:24:13 +0000
Message-ID: <491431.rc3224841694@nixpkgs.nixlore.dev>
In-Reply-To: <491431.rc2935555154@nixpkgs.nixlore.dev>
References: <491431@nixpkgs.nixlore.dev> <491431.rc2935555154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491431#discussion_r3224841694
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
> @@ -0,0 +1,223 @@
> [...]
> +      ls -la ${clipper2}/lib/ || true
> +      ls -la ${glm}/lib/cmake/ || true
> +
> +      VENDOR_DIR="../microcad-0.3.0-vendor"
> +      DEPS_FILE=$(find "$VENDOR_DIR" -name manifoldDeps.cmake | head -n1)
> +      BUILD_RS=$(find "$VENDOR_DIR" -name build.rs -path "*/manifold-rs-*" | head -n1)
> +
> +      # ---- Patch manifoldDeps.cmake (unchanged) ----

So, I’ve read through the content of both links. Unfortunately, the README only explains how to incorporate patches into NIX package declarations. I already know that. What it doesn’t explain, unfortunately, is how to write such patch files. I’ve never written a patch file before, and my attempts at doing so haven’t been successful. So my solution seems to be working. That’s why I’m sticking with it.
