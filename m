From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytask: fix tests
Date: Tue, 14 Oct 2025 03:09:25 +0000
Message-ID: <451744.rc2427797640@nixpkgs.nixlore.dev>
In-Reply-To: <451744.rc2427681335@nixpkgs.nixlore.dev>
References: <451744@nixpkgs.nixlore.dev> <451744.rc2427681335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451744#discussion_r2427797640
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -27,7 +28,6 @@ buildPythonPackage rec {
>    pname = "pytask";
>    version = "0.5.5";
>    pyproject = true;
> -  disabled = pythonOlder "3.8";

We only have Python 3.10 and above in Nixpkgs, so that's more than fine.
