From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 18:26:06 +0000
Message-ID: <463349.rc2550625276@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2550501093@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2550501093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2550625276
X-GitHub-Login: dotlambda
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

It's not:
```
$ ls -l result/bin
total 7729
-r-xr-xr-x 1 root root 21231944 Dec 31  1969 extism-js
```
