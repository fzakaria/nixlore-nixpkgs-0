From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Thu, 24 Sep 2026 19:40:25 +0000
Message-ID: <566570.rc4097715190@nixpkgs.nixlore.dev>
In-Reply-To: <566570.rc4097684720@nixpkgs.nixlore.dev>
References: <566570@nixpkgs.nixlore.dev> <566570.rc4097684720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566570#discussion_r4097715190
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyamg/default.nix b/pkgs/development/python-modules/pyamg/default.nix
> @@ -60,6 +60,7 @@ buildPythonPackage rec {
>      changelog = "https://github.com/pyamg/pyamg/blob/v${version}/changelog.md";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ stephen-huan ];
> -    broken = stdenv.hostPlatform.isDarwin && lib.versionAtLeast python.version "3.14";

You could debug through nixpkgs-review-gha if you can use GitHub builders, or using the Community builders here: https://nix-community.org/community-builders/
