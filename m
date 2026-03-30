From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Mon, 30 Mar 2026 01:22:03 +0000
Message-ID: <502031.rc3007110485@nixpkgs.nixlore.dev>
In-Reply-To: <502031.rc2977315979@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.rc2977315979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3007110485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -65,8 +82,9 @@ python3.pkgs.buildPythonPackage rec {
>        reduces costs and improves performance.
>      '';
>      homepage = "https://github.com/robusta-dev/krr";
> -    changelog = "https://github.com/robusta-dev/krr/releases/tag/v${src.rev}";
> +    changelog = "https://github.com/robusta-dev/krr/releases/tag/${src.tag}";
>      license = lib.licenses.mit;
> +    broken = lib.versionAtLeast python3.pkgs.pydantic.version "2";

> django's `test_media_root_pathlib` (sandbox issue).

But that doesn't happen with pydantic v2?
