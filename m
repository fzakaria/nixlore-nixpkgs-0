From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souffle-lsp-plugin: init at 0.3.8
Date: Thu, 26 Mar 2026 05:03:32 +0000
Message-ID: <502397.rc2992484392@nixpkgs.nixlore.dev>
In-Reply-To: <502397.patch.a51b7a398aed@nixpkgs.nixlore.dev>
References: <502397@nixpkgs.nixlore.dev> <502397.patch.a51b7a398aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502397#discussion_r2992484392
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/souffle-lsp-plugin/package.nix b/pkgs/by-name/so/souffle-lsp-plugin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Soufflé Datalog Language Server";
> +    homepage = "https://github.com/jdaridis/souffle-lsp-plugin";
> +    changelog = "https://github.com/jdaridis/souffle-lsp-plugin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.unfree;
> +    inherit (jdk_headless.meta) platforms;

```suggestion
    inherit (jre.meta) platforms;
```
