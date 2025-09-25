From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishin: 0.12.6 -> 0.20.1
Date: Thu, 25 Sep 2025 13:12:56 +0000
Message-ID: <445926.rc2379043518@nixpkgs.nixlore.dev>
In-Reply-To: <445926.patch.8c4c81665c1b@nixpkgs.nixlore.dev>
References: <445926@nixpkgs.nixlore.dev> <445926.patch.8c4c81665c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445926#discussion_r2379043518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -4,19 +4,21 @@
>    buildNpmPackage,
>    fetchFromGitHub,
>    electron_36,
> +  dart-sass,
> +  pnpm,

```suggestion
  pnpm_10,
```
