From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: Remove l0b0 as maintainer
Date: Sat, 24 Oct 2026 19:58:13 +0000
Message-ID: <578439.rc4368330878@nixpkgs.nixlore.dev>
In-Reply-To: <578439.patch.2f9db26a860c@nixpkgs.nixlore.dev>
References: <578439@nixpkgs.nixlore.dev> <578439.patch.2f9db26a860c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578439#discussion_r4368330878
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
> @@ -118,7 +118,6 @@ let
>        changelog = "https://nbqa.readthedocs.io/en/latest/history.html";
>        description = "Run ruff, isort, pyupgrade, mypy, pylint, flake8, black, blacken-docs, and more on Jupyter Notebooks";
>        license = lib.licenses.mit;
> -      maintainers = with lib.maintainers; [ l0b0 ];

It's technically dead code, but i would prefer to leave an empty maintainers handle like so:

```
maintainers = [ ];
```

Reason being that packages really should have a maintainer and that makes it clearer that there should actually be something.
