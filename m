From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-keylookup: init at 0.10.0
Date: Sat, 17 Oct 2026 01:23:21 +0000
Message-ID: <489352.rc4300710766@nixpkgs.nixlore.dev>
In-Reply-To: <489352.patch.2f7996b5f17d@nixpkgs.nixlore.dev>
References: <489352@nixpkgs.nixlore.dev> <489352.patch.2f7996b5f17d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489352#discussion_r4300710766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-keylookup/package.nix b/pkgs/by-name/ag/age-keylookup/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  buildGoLatestModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +buildGoLatestModule (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
this is supposed to be used by tools that really need it, not normal programs.
