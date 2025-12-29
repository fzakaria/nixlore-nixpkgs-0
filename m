From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dulwich: rationalize test exclusions, adopt
Date: Mon, 29 Dec 2025 22:50:26 +0000
Message-ID: <474901.rc2651899938@nixpkgs.nixlore.dev>
In-Reply-To: <474901.patch.ad6e1340c802@nixpkgs.nixlore.dev>
References: <474901@nixpkgs.nixlore.dev> <474901.patch.ad6e1340c802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474901#discussion_r2651899938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
> @@ -55,9 +52,6 @@ buildPythonPackage rec {
>  
>    dependencies = [
>      urllib3
> -  ]
> -  ++ lib.optionals (pythonOlder "3.11") [
> -    typing-extensions

remove from inputs
