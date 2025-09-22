From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Mon, 22 Sep 2025 12:20:08 +0000
Message-ID: <444745.rc2368056987@nixpkgs.nixlore.dev>
In-Reply-To: <444745.rc2367973679@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev> <444745.rc2367973679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#discussion_r2368056987
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sat-tmp/default.nix b/pkgs/development/python-modules/sat-tmp/default.nix
> @@ -30,6 +30,8 @@ buildPythonPackage rec {
>  
>    # no pytest tests exist

~~I will disregard drive-by fix suggestions. I do not care about fixing tiny miscellaneous nitpicks about the derivations "while we're at it", I need working updateScripts and a functioning updating workflow.~~

Edit: Fix is less urgent now, so sure.
