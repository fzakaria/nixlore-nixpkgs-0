From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yashiki: init at 0.14.0
Date: Sat, 06 Jun 2026 17:03:02 +0000
Message-ID: <528221.rc3367896726@nixpkgs.nixlore.dev>
In-Reply-To: <528221.patch.23fe2ffa3f84@nixpkgs.nixlore.dev>
References: <528221@nixpkgs.nixlore.dev> <528221.patch.23fe2ffa3f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528221#discussion_r3367896726
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yashiki/package.nix b/pkgs/by-name/ya/yashiki/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  versionCheckProgramArg = "version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "macOS tiling window manager";
> +    homepage = "https://github.com/typester/yashiki";
> +    changelog = "https://github.com/typester/yashiki/releases/tag/yashiki-v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/typester/yashiki/releases/tag/${finalAttrs.src.tag}";
```
