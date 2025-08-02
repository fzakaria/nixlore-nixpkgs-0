From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eon: init at 0.2.0
Date: Sat, 02 Aug 2025 17:04:18 +0000
Message-ID: <430272.rc2249324005@nixpkgs.nixlore.dev>
In-Reply-To: <430272.patch.5a7caa466510@nixpkgs.nixlore.dev>
References: <430272@nixpkgs.nixlore.dev> <430272.patch.5a7caa466510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430272#discussion_r2249324005
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eo/eon/package.nix b/pkgs/by-name/eo/eon/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = {
> +    description = "Simple and friendly config format";
> +    longDescription = ''
> +      The simple and friendly config format aimed to be a replacement
> +      for Toml and Yaml.
> +    '';
> +    homepage = "https://github.com/emilk/eon";
> +    changelog = "https://github.com/emilk/eon/blob/${finalAttrs.src.tag}/RELEASES.md";

https://github.com/NixOS/nixpkgs/issues/367739
```suggestion
    changelog = "https://github.com/emilk/eon/blob/${finalAttrs.version}/RELEASES.md";
```
