From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wren, wren-cli: init at 0.4.0
Date: Thu, 21 May 2026 02:47:42 +0000
Message-ID: <476592.rc3278349102@nixpkgs.nixlore.dev>
In-Reply-To: <476592.patch.42b44fcd6091@nixpkgs.nixlore.dev>
References: <476592@nixpkgs.nixlore.dev> <476592.patch.42b44fcd6091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476592#discussion_r3278349102
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wren/package.nix b/pkgs/by-name/wr/wren/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Small, fast, class-based concurrent scripting language";
> +    homepage = "https://wren.io/";
> +    changelog = "https://github.com/wren-lang/wren/blob/${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/wren-lang/wren/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
