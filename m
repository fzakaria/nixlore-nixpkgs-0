From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sipsimple: fix build with gcc15; refactor and modernize
Date: Thu, 08 Jan 2026 16:03:06 +0000
Message-ID: <477157.rc2672948977@nixpkgs.nixlore.dev>
In-Reply-To: <477157.rc2672682206@nixpkgs.nixlore.dev>
References: <477157@nixpkgs.nixlore.dev> <477157.rc2672682206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477157#discussion_r2672948977
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15654,6 +15654,8 @@ self: super: with self; {
>  
>    python3-saml = callPackage ../development/python-modules/python3-saml { };
>  
> +  python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };

Actually, `python3-sipsimple` is correct in this case:

* https://github.com/AGProjects/python3-sipsimple/blob/5.3.3.2-mac/sipsimple/__info__.py#L4
* https://github.com/AGProjects/python3-sipsimple/blob/5.3.3.2-mac/setup.py#L29

It's what ends up in the METADATA file in the output.
