From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin-desktop: init at 0.1.3
Date: Sun, 05 Oct 2025 15:13:51 +0000
Message-ID: <448422.rc2404529340@nixpkgs.nixlore.dev>
In-Reply-To: <448422.rc2404523523@nixpkgs.nixlore.dev>
References: <448422@nixpkgs.nixlore.dev> <448422.rc2404523523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448422#discussion_r2404529340
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package.nix b/pkgs/by-name/at/atuin-desktop/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    fi
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # Ensure the binary can find all required libraries
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}

I'll double check. I don't think it did but I'll verify when I'm back at my computer.
