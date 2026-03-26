From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark: init at 1.2.0, add NixOS module and test
Date: Thu, 26 Mar 2026 22:09:03 +0000
Message-ID: <498942.rc2997917028@nixpkgs.nixlore.dev>
In-Reply-To: <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev> <498942.patch.a469aa29b0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942#discussion_r2997917028
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    pythonPath = python3Packages.makePythonPath pythonDeps;
> +    tests.shelfmark = nixosTests.shelfmark;
> +  };
> +
> +  meta = {
> +    description = "Self-hosted web interface for searching and downloading books and audiobooks";
> +    homepage = "https://github.com/calibrain/shelfmark";
> +    changelog = "https://github.com/calibrain/shelfmark/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/calibrain/shelfmark/releases/tag/${finalAttrs.src.tag}";
```
