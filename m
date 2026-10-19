From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuklear: init at 4.13.3
Date: Mon, 19 Oct 2026 03:37:14 +0000
Message-ID: <575813.rc4310114893@nixpkgs.nixlore.dev>
In-Reply-To: <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
References: <575813@nixpkgs.nixlore.dev> <575813.patch.79727d12486b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575813#discussion_r4310114893
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuklear/package.nix b/pkgs/by-name/nu/nuklear/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm 644 nuklear.h -t $out/include
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A single-header ANSI C immediate mode cross-platform GUI library";

```suggestion
    description = "Single-header ANSI C immediate mode cross-platform GUI library";
```

Short description can't start with an article.
