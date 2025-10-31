From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nsapi: 3.1.2 -> 3.1.3
Date: Fri, 31 Oct 2025 05:48:22 +0000
Message-ID: <456857.rc2480229832@nixpkgs.nixlore.dev>
In-Reply-To: <456857.patch.09ea7af633f2@nixpkgs.nixlore.dev>
References: <456857@nixpkgs.nixlore.dev> <456857.patch.09ea7af633f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456857#discussion_r2480229832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsapi/default.nix b/pkgs/development/python-modules/nsapi/default.nix
> @@ -4,21 +4,18 @@
>    fetchFromGitHub,
>    pythonOlder,
>    pytz,
> -  setuptools,

This shouldn't be removed.
