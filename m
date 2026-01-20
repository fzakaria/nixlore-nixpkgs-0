From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove superfluous pythonAtLeast
Date: Tue, 20 Jan 2026 08:03:16 +0000
Message-ID: <481858.rc2707208117@nixpkgs.nixlore.dev>
In-Reply-To: <481858.patch.bb3cb9b61967@nixpkgs.nixlore.dev>
References: <481858@nixpkgs.nixlore.dev> <481858.patch.bb3cb9b61967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481858#discussion_r2707208117
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crashtest/default.nix b/pkgs/development/python-modules/crashtest/default.nix
> @@ -2,14 +2,12 @@
> [...]
> -  pythonAtLeast,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "crashtest";
>    version = "0.4.1";
>    format = "setuptools";
> -  disabled = !(pythonAtLeast "3.6");

that one is sneaky 👀
