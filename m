From: "dabao1955" <dabao1955@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sat, 16 Aug 2025 16:06:35 +0000
Message-ID: <433118.rc2280489670@nixpkgs.nixlore.dev>
In-Reply-To: <433118.rc2280488158@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev> <433118.rc2280488158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#discussion_r2280489670
X-GitHub-Login: dabao1955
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

default install step cannot install license
