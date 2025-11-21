From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 17:35:19 +0000
Message-ID: <463349.rc2550504334@nixpkgs.nixlore.dev>
In-Reply-To: <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2550504334
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    libgcc

nit: feels odd to use stdenvNoCC but then use essentially stdenv.cc.cc. I won't request changing it though.
