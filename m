From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests: migrate some tests from all-packages
Date: Sun, 18 Jan 2026 15:07:38 +0000
Message-ID: <435000.rc2702490799@nixpkgs.nixlore.dev>
In-Reply-To: <435000.patch.9e568d613d1a@nixpkgs.nixlore.dev>
References: <435000@nixpkgs.nixlore.dev> <435000.patch.9e568d613d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435000#discussion_r2702490799
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -163,7 +167,7 @@ rec {
>            "nixos.tests.proxy"
>            "nixos.tests.simple"
>            "nixpkgs.jdk"
> -          "nixpkgs.tests-stdenv-gcc-stageCompare"
> +          "nixpkgs.tetsts.stdenv.tests-stdenv-gcc-stageCompare"

```suggestion
          "nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
```
