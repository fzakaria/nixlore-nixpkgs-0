From: "cspeardev" <cspeardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vintagestory-server: init at 1.21.5
Date: Thu, 16 Oct 2025 20:06:14 +0000
Message-ID: <452440.rc2437334690@nixpkgs.nixlore.dev>
In-Reply-To: <452440.rc2435965353@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev> <452440.rc2435965353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440#discussion_r2437334690
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r * $out/

Yes, this would work better and is more in line with the existing `vintagestory` package. Addressed in https://github.com/NixOS/nixpkgs/pull/452440/commits/2f18b541aa1d71142d8964b392f8e858ecd42e57
