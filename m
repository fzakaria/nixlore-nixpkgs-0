From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Sun, 10 May 2026 13:12:44 +0000
Message-ID: <500048.rc3214897497@nixpkgs.nixlore.dev>
In-Reply-To: <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.patch.cc5d4e9bc30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3214897497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  cargoBuildFlags = [ "--package=js-pdk-core" ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    changelog = "https://github.com/extism/js-pdk/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/extism/js-pdk/releases/tag/${finalAttrs.src.tag}";
```
