From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 18:41:06 +0000
Message-ID: <463349.rc2550655844@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2550501093@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2550501093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2550655844
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  buildInputs = [
> +    libgcc
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dt $out/bin extism-js

I'm saying on other systems. On my system it happens to be executable.
EDIT: okay according to the manpage the default is always 755.
