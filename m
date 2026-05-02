From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] css-variables-language-server: init at 2.8.4
Date: Sat, 02 May 2026 14:23:14 +0000
Message-ID: <512618.rc3176751482@nixpkgs.nixlore.dev>
In-Reply-To: <512618.patch.397f59e7d076@nixpkgs.nixlore.dev>
References: <512618@nixpkgs.nixlore.dev> <512618.patch.397f59e7d076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512618#discussion_r3176751482
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/css-variables-language-server/package.nix b/pkgs/by-name/cs/css-variables-language-server/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    mv $out/bin/index.js $out/bin/css-variables-language-server
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "CSS Variables Language Server in node.";

```suggestion
    description = "CSS Variables Language Server in node";
```
small nit, see [docs](https://nixos.org/manual/nixpkgs/stable/#var-meta-description)
