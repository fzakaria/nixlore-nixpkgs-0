From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Wed, 13 May 2026 11:22:34 +0000
Message-ID: <491453.rc3233735084@nixpkgs.nixlore.dev>
In-Reply-To: <491453.rc3134441657@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.rc3134441657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r3233735084
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/bin $out/share/azure-mcp
> +
> +    # Install the binary and supporting files.
> +    cp -r ./* $out/share/azure-mcp/

Thanks for the review. Fixed in more recent commits.
