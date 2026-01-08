From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sipsimple: fix build with gcc15; refactor and modernize
Date: Thu, 08 Jan 2026 15:41:36 +0000
Message-ID: <477157.rc2672866632@nixpkgs.nixlore.dev>
In-Reply-To: <477157.rc2672682206@nixpkgs.nixlore.dev>
References: <477157@nixpkgs.nixlore.dev> <477157.rc2672682206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477157#discussion_r2672866632
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15654,6 +15654,8 @@ self: super: with self; {
>  
>    python3-saml = callPackage ../development/python-modules/python3-saml { };
>  
> +  python3-sipsimple = callPackage ../development/python-modules/python3-sipsimple { };

Ah, thanks for the info, that's good to know. Would you suggest renaming it again or would it be fine to keep it as `python3-sipsimple` since it's [already like this in repology](https://repology.org/project/python%3Apython3-sipsimple/versions)? If it's the former, perhaps we could do it for all similar packages?
