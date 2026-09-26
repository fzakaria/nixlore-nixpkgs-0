From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-mouse: unstable-2024-02-23 -> 7.2.0
Date: Sat, 26 Sep 2026 08:51:03 +0000
Message-ID: <521083.rc4110752262@nixpkgs.nixlore.dev>
In-Reply-To: <521083.rc3262693592@nixpkgs.nixlore.dev>
References: <521083@nixpkgs.nixlore.dev> <521083.rc3262693592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521083#discussion_r4110752262
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
> @@ -8,21 +8,29 @@
> [...]
> -    hash = "sha256-0X/7SIfSnlEL98fxJBAYrHAkRmdtymqA7xBmVoa5VIw=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-/p+Vg5SzyIH2m0OWthKQ3xgV1KJlAlr1M0bdIi8O2Po=";
>    };
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  enableParallelBuilding = true;

`__structuredAttrs = true;` is fine (but not strictly necessary), the other two are merely noise (enabled by default/no effect for a pure python package)
