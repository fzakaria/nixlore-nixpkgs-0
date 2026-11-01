From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.transaction: 5.0 -> 5.1
Date: Sun, 01 Nov 2026 00:10:59 +0000
Message-ID: <561084.rc4433786256@nixpkgs.nixlore.dev>
In-Reply-To: <561084.patch.49c40ffccb36@nixpkgs.nixlore.dev>
References: <561084@nixpkgs.nixlore.dev> <561084.patch.49c40ffccb36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561084#discussion_r4433786256
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doublemetaphone/default.nix b/pkgs/development/python-modules/doublemetaphone/default.nix
> @@ -41,6 +41,9 @@ buildPythonPackage rec {
>      "doublemetaphone"
>    ];
>  
> +  # packaging.version.InvalidVersion: Invalid version: '1.2i'

The version should be 1.2: https://pypi.org/project/DoubleMetaphone/#history
