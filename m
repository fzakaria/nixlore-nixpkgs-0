From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Mon, 31 Aug 2026 12:45:28 +0000
Message-ID: <498415.rc3894562616@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.4362d838ed02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3894562616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shinestacker/package.nix b/pkgs/by-name/sh/shinestacker/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  lib,
> +  python314,
> +  fetchFromGitHub,
> +}:
> +
> +python314.pkgs.buildPythonApplication (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
