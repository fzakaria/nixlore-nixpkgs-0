From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: init at 0.29.0
Date: Sat, 07 Mar 2026 13:14:11 +0000
Message-ID: <496607.rc2899715910@nixpkgs.nixlore.dev>
In-Reply-To: <496607.patch.1cf2ec386732@nixpkgs.nixlore.dev>
References: <496607@nixpkgs.nixlore.dev> <496607.patch.1cf2ec386732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496607#discussion_r2899715910
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -0,0 +1,95 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  git,

```suggestion
  gitMinimal,
```

Try if `gitMinimal` is enough.
