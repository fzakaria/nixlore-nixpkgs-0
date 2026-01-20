From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: patch tests for Python 3.14
Date: Tue, 20 Jan 2026 00:06:40 +0000
Message-ID: <480424.rc2706355978@nixpkgs.nixlore.dev>
In-Reply-To: <480424.patch.17b8e71cb320@nixpkgs.nixlore.dev>
References: <480424@nixpkgs.nixlore.dev> <480424.patch.17b8e71cb320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480424#discussion_r2706355978
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -3,6 +3,7 @@
>    stdenv,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  pythonAtLeast,

```suggestion
```
