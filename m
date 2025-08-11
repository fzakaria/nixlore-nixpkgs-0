From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uplift: init at 2.26.0
Date: Mon, 11 Aug 2025 23:27:11 +0000
Message-ID: <431097.rc2268221946@nixpkgs.nixlore.dev>
In-Reply-To: <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
References: <431097@nixpkgs.nixlore.dev> <431097.patch.7161def4d57d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431097#discussion_r2268221946
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/uplift/package.nix b/pkgs/by-name/up/uplift/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      Built for Continuous Integration (CI), Uplift is incredibly
> +      simple to use, and its modular design allows you to choose which
> +      release cycle features you want to incorporate into your
> +      workflow. It adheres to the Semantic Versioning specification
> +      and plays nicely with other tools.
> +    '';
> +    homepage = "https://github.com/gembaadvantage/uplift";
> +    changelog = "https://github.com/gembaadvantage/uplift/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/gembaadvantage/uplift/releases/tag/v${finalAttrs.version}";
```
