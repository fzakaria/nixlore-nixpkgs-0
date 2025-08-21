From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 18:58:21 +0000
Message-ID: <435632.rc2291893964@nixpkgs.nixlore.dev>
In-Reply-To: <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev> <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#discussion_r2291893964
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -66,13 +61,14 @@ python3Packages.buildPythonApplication rec {
>        operating system or distribution you are running, what theme or
>        icon set you are using, etc.
>      '';
> -    homepage = "https://github.com/hykilpikonna/HyFetch";
> +    homepage = "https://github.com/hykilpikonna/hyfetch";
>      license = lib.licenses.mit;

Non-blocking nit:
```suggestion
    homepage = "https://github.com/hykilpikonna/hyfetch";
    changelog = "https://github.com/hykilpikonna/hyfetch/releases/tag/${finalAttrs.version}";
    license = lib.licenses.mit;
```
