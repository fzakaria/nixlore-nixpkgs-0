From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: 1.44.21 -> 1.45.56
Date: Fri, 11 Sep 2026 04:05:53 +0000
Message-ID: <547241.rc3985826206@nixpkgs.nixlore.dev>
In-Reply-To: <547241.rc3985797448@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev> <547241.rc3985797448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241#discussion_r3985826206
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -369,6 +369,9 @@ buildPythonPackage rec {
>    ];
>  
>    disabledTestPaths = [

Actually looks like these have been fixed in https://github.com/getmoto/moto/releases/tag/5.2.3

- https://github.com/getmoto/moto/pull/10074
- https://github.com/getmoto/moto/pull/10125
