From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cx-freeze: fix build
Date: Mon, 23 Mar 2026 02:29:48 +0000
Message-ID: <502380.rc2972543552@nixpkgs.nixlore.dev>
In-Reply-To: <502380.patch.a793a02f5bd0@nixpkgs.nixlore.dev>
References: <502380@nixpkgs.nixlore.dev> <502380.patch.a793a02f5bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502380#discussion_r2972543552
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
> @@ -83,11 +82,20 @@ buildPythonPackage rec {
>      pytestCheckHook
>      writableTmpDirAsHomeHook
>      versionCheckHook
> +
> +    anyio
> +    bcrypt

oops leftover from testing!
