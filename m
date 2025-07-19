From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Sat, 19 Jul 2025 10:12:51 +0000
Message-ID: <426616.rc2217267113@nixpkgs.nixlore.dev>
In-Reply-To: <426616.patch.34ba803ef29b@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev> <426616.patch.34ba803ef29b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#discussion_r2217267113
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwgen-secure/package.nix b/pkgs/by-name/pw/pwgen-secure/package.nix
> @@ -14,7 +14,6 @@ buildPythonApplication rec {
>    pyproject = true;
>  
>    # it needs `secrets` which was introduced in 3.6
> -  disabled = pythonOlder "3.6";

The comment should be removed as well.
