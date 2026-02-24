From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: Add crucial packages to the standard shell environment
Date: Tue, 24 Feb 2026 21:18:39 +0000
Message-ID: <489519.rc2849599469@nixpkgs.nixlore.dev>
In-Reply-To: <489519.patch.1b7bce453595@nixpkgs.nixlore.dev>
References: <489519@nixpkgs.nixlore.dev> <489519.patch.1b7bce453595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489519#discussion_r2849599469
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -87,6 +88,7 @@ let
>        gnused
>        gnutar
>        gzip
> +      python3

```suggestion
      python3 # for end-user running nixpkgs bazel on NixOS and using rules_python, we need to have system python3, and hermetic script startup flag won't work ootb because of nixos linker
```
or something along those lines (just want to park the context somewhere, being in this PR discussions it hopefully won't be fully forgotten, so not a blocker to put it into code comments)
