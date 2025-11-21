From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 18:22:49 +0000
Message-ID: <463349.rc2550618252@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2550504334@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2550504334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2550618252
X-GitHub-Login: dotlambda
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

Just using stdenv isn't enough to build though. And note that we really don't need a compiler.
