From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytask: fix tests
Date: Tue, 14 Oct 2025 01:28:29 +0000
Message-ID: <451744.rc2427681335@nixpkgs.nixlore.dev>
In-Reply-To: <451744.patch.34877f9d3614@nixpkgs.nixlore.dev>
References: <451744@nixpkgs.nixlore.dev> <451744.patch.34877f9d3614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451744#discussion_r2427681335
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytask/default.nix b/pkgs/development/python-modules/pytask/default.nix
> @@ -27,7 +28,6 @@ buildPythonPackage rec {
>    pname = "pytask";
>    version = "0.5.5";
>    pyproject = true;
> -  disabled = pythonOlder "3.8";

I don't know how much it matters but the `pyproject.toml` claims to only support python >= 3.10 while they actively test 3.9 and above.
