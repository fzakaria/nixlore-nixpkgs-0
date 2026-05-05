From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coapthon3: 1.0.2 -> 1.01
Date: Tue, 05 May 2026 13:58:48 +0000
Message-ID: <516697.rc3189005633@nixpkgs.nixlore.dev>
In-Reply-To: <516697.patch.15fdc99f4a09@nixpkgs.nixlore.dev>
References: <516697@nixpkgs.nixlore.dev> <516697.patch.15fdc99f4a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516697#discussion_r3189005633
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coapthon3/default.nix b/pkgs/development/python-modules/coapthon3/default.nix
> @@ -8,15 +8,15 @@
>  
>  buildPythonPackage rec {
>    pname = "coapthon3";
> -  version = "1.0.2";
> +  version = "1.01";

Looks like this is an older version.

It probably confused the bot because the second dot between `0` and `1` is missing (which is very likely the maintainer's mistake).

@ryantm: Any suggestions on what we should do here? Can we somehow mark `1.01` as an incorrect version so that @r-ryantm ignores it?
