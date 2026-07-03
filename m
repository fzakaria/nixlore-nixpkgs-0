From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Fri, 03 Jul 2026 16:08:07 +0000
Message-ID: <525155.rc3520937891@nixpkgs.nixlore.dev>
In-Reply-To: <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev> <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#discussion_r3520937891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
> @@ -32,7 +31,7 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "gradio-client";
> -  version = "2.3.0";
> +  version = "2.5.0";

I find it very odd that version is not inherited but src, but at least there is a check if the versions match.
