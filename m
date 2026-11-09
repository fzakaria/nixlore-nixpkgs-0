From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaledis: init at 4.1.0
Date: Mon, 09 Nov 2026 20:47:31 +0000
Message-ID: <576913.rc4517791894@nixpkgs.nixlore.dev>
In-Reply-To: <576913.patch.1eae5e878098@nixpkgs.nixlore.dev>
References: <576913@nixpkgs.nixlore.dev> <576913.patch.1eae5e878098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576913#discussion_r4517791894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaledis/package.nix b/pkgs/by-name/ka/kaledis/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +      --add-flags "$out/libexec/kaledis"
> +  '';
> +
> +  meta = {
> +    description = "Luau Transpiler for Love2D";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/orpos/kaledis";
> +    changelog = "https://github.com/orpos/kaledis/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/orpos/kaledis/releases/tag/${finalAttrs.src.tag}";
```
