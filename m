From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: init at 0.4.0
Date: Sun, 21 Dec 2025 19:57:00 +0000
Message-ID: <472964.rc2638068474@nixpkgs.nixlore.dev>
In-Reply-To: <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
References: <472964@nixpkgs.nixlore.dev> <472964.patch.84664fb9bbc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472964#discussion_r2638068474
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cantus/package.nix b/pkgs/by-name/ca/cantus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libxkbcommon
> +  ]
> +  ++ runtimeDependencies;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A beautiful interactive music widget for wayland";

```suggestion
    description = "Beautiful interactive music widget for Wayland";
```
No articles in the beginning (https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) + kinda nitpick, but the README has Wayland capitalized
