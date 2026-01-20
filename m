From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: patch tests for Python 3.14
Date: Tue, 20 Jan 2026 00:43:10 +0000
Message-ID: <480424.rc2706396298@nixpkgs.nixlore.dev>
In-Reply-To: <480424.rc2706355978@nixpkgs.nixlore.dev>
References: <480424@nixpkgs.nixlore.dev> <480424.rc2706355978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480424#discussion_r2706396298
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -3,6 +3,7 @@
>    stdenv,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  pythonAtLeast,

Drat. Fixed.
