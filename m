From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Thu, 09 Apr 2026 14:45:16 +0000
Message-ID: <504814.rc3058644613@nixpkgs.nixlore.dev>
In-Reply-To: <504814.rc3057747846@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev> <504814.rc3057747846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#discussion_r3058644613
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/seshat/default.nix b/pkgs/by-name/el/element-desktop/seshat/default.nix
> @@ -1,74 +1,54 @@
> [...]
> +
> +    mkdir -p "$out"
> +    mv "index."{node,js} "$out"
> +
>      runHook postInstall
>    '';
>  
> +  doCheck = false;

It did not on a previous iteration, i will remove that
