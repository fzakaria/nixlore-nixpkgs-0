From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sat, 16 Aug 2025 16:10:45 +0000
Message-ID: <433118.rc2280491045@nixpkgs.nixlore.dev>
In-Reply-To: <433118.rc2280488158@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev> <433118.rc2280488158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#discussion_r2280491045
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
> @@ -4,28 +4,33 @@
> [...]
> +  cmakeFlags = [ ];
> +
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 ruri $out/bin/ruri
> +    install -Dm644 ../LICENSE $out/share/licenses/${finalAttrs.pname}/LICENSE
>      runHook postInstall
>    '';

I don't think it's necessary.  We've already specified the license in meta.
