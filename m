From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-wakatime-ls: init at 0.1.10
Date: Mon, 08 Jun 2026 17:17:27 +0000
Message-ID: <512098.rc3375084422@nixpkgs.nixlore.dev>
In-Reply-To: <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
References: <512098@nixpkgs.nixlore.dev> <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512098#discussion_r3375084422
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-wakatime-ls/package.nix b/pkgs/by-name/ze/zed-wakatime-ls/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "WakatTime language server for Zed";
> +    homepage = "https://github.com/wakatime/zed-wakatime";
> +    changelog = "https://github.com/wakatime/zed-wakatime/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/wakatime/zed-wakatime/releases/tag/${finalAttrs.src.tag}";
```
nitpick
