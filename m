From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Fri, 03 Jul 2026 16:09:42 +0000
Message-ID: <525155.rc3520943267@nixpkgs.nixlore.dev>
In-Reply-To: <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev> <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#discussion_r3520943267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hf-gradio/default.nix b/pkgs/development/python-modules/hf-gradio/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "hf-gradio";
> +  version = "0.4.1";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  # No tags on GitHub

https://github.com/gradio-app/hf-gradio/issues/2
