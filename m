From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 23:57:12 +0000
Message-ID: <497465.rc3012747113@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3012747113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +      find . -type d -name node_modules -exec cp -R --parents {} $out \;
> +
> +      runHook postInstall
> +    '';
> +
> +    outputHash = "sha256-P0d3HT9I0+AgpXEuOTh9mESrPxQYB4E6ObsDYWrinuY=";
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";

```suggestion
    outputHash = "sha256-P0d3HT9I0+AgpXEuOTh9mESrPxQYB4E6ObsDYWrinuY=";
    outputHashMode = "recursive";
```
