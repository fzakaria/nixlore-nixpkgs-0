From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.10 -> 1.12.14
Date: Thu, 09 Apr 2026 12:20:56 +0000
Message-ID: <504814.rc3057747846@nixpkgs.nixlore.dev>
In-Reply-To: <504814.patch.5d7966d3d48c@nixpkgs.nixlore.dev>
References: <504814@nixpkgs.nixlore.dev> <504814.patch.5d7966d3d48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504814#discussion_r3057747846
X-GitHub-Login: teutat3s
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

I tested with `doCheck = true;` and it worked fine, why disable tests here?
