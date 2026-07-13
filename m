From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kikit: pin solidpython to setuptools_80, patch for numpy2 changes
Date: Mon, 13 Jul 2026 05:23:00 +0000
Message-ID: <541311.rc3568214745@nixpkgs.nixlore.dev>
In-Reply-To: <541311.patch.784efc9aef77@nixpkgs.nixlore.dev>
References: <541311@nixpkgs.nixlore.dev> <541311.patch.784efc9aef77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541311#discussion_r3568214745
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikit/solidpython/default.nix b/pkgs/by-name/ki/kikit/solidpython/default.nix
> @@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
>  
>    propagatedBuildInputs = [
>      ply
> -    setuptools
> +    setuptools_80

Could you add a quick comment explaining why the pin, ideally with a link to an issue upstream?
