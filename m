From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.5.2 -> 2.6.0
Date: Mon, 03 Aug 2026 21:50:53 +0000
Message-ID: <548913.rc3707925424@nixpkgs.nixlore.dev>
In-Reply-To: <548913.rc3707859072@nixpkgs.nixlore.dev>
References: <548913@nixpkgs.nixlore.dev> <548913.rc3707859072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548913#discussion_r3707925424
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -57,18 +57,24 @@ buildPythonPackage (finalAttrs: {
>    nativeCheckInputs = [
>      addBinToPathHook
>      pytest-asyncio
> +    pytest-xdist

You're right. And this was actually the reason for the other tests to fail randomly.
