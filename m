From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 12 Oct 2026 22:49:16 +0000
Message-ID: <565611.rc4253018729@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4253018729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "MSLA/DLP file analysis, calibration, repair and conversion tool";
> +    homepage = "https://github.com/sn4k3/UVtools";
> +    changelog = "https://github.com/sn4k3/UVtools/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/sn4k3/UVtools/releases/tag/${finalAttrs.src.tag}";
```
