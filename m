From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jotty: init at 2.5.0
Date: Fri, 13 Nov 2026 02:01:57 +0000
Message-ID: <585998.rc4558820173@nixpkgs.nixlore.dev>
In-Reply-To: <585998.patch.da0bb13d23ac@nixpkgs.nixlore.dev>
References: <585998@nixpkgs.nixlore.dev> <585998.patch.da0bb13d23ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585998#discussion_r4558820173
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jotty/package.nix b/pkgs/by-name/jo/jotty/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  __structuredAttrs = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Opinionated Wayland-native terminal emulator";

Our contributing guidelines state that subjective language should be avoided in `meta.description`.

https://github.com/NixOS/nixpkgs/blob/042fa0827d5b1074d4a63f742f7ca565aa5dd5b3/pkgs/README.md?plain=1#L507

```suggestion
    description = "Wayland-native terminal emulator";
```
