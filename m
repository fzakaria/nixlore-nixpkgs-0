From: "korih" <korih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift: init at 0.4.3
Date: Fri, 26 Jun 2026 23:49:37 +0000
Message-ID: <535471.rc3484629972@nixpkgs.nixlore.dev>
In-Reply-To: <535471.rc3479094708@nixpkgs.nixlore.dev>
References: <535471@nixpkgs.nixlore.dev> <535471.rc3479094708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535471#discussion_r3484629972
X-GitHub-Login: korih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rift/package.nix b/pkgs/by-name/ri/rift/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = {
> +    description = "Rust Tiling window manager for macOS";
> +    homepage = "https://github.com/acsandmann/rift";
> +    changelog = "https://github.com/acsandmann/rift/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "rift";
> +    platforms = lib.platforms.darwin;
> +  };

rift is apache 2.0 https://github.com/acsandmann/rift/blob/main/LICENSE
