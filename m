From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.custom-css: init at unstable-2026-09-14
Date: Mon, 02 Nov 2026 04:54:29 +0000
Message-ID: <581608.rc4439027685@nixpkgs.nixlore.dev>
In-Reply-To: <581608.patch.6b622145112b@nixpkgs.nixlore.dev>
References: <581608@nixpkgs.nixlore.dev> <581608.patch.6b622145112b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581608#discussion_r4439027685
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/custom-css/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preBuild = ''
> +    make
> +  '';
> +
> +  files = ''
> +    (:defaults "custom-css-module.so")
> +  '';
> +

```suggestion
  passthru.updateScript = unstableGitUpdater { };
```

With this, our bot will create PRs updating this package.
