From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-gnn: init at 1.0.3
Date: Fri, 21 Nov 2025 18:53:11 +0000
Message-ID: <439339.rc2550681553@nixpkgs.nixlore.dev>
In-Reply-To: <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
References: <439339@nixpkgs.nixlore.dev> <439339.patch.7314ccc3f25e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439339#discussion_r2550681553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-vizier/default.nix b/pkgs/development/python-modules/google-vizier/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pytestCheckHook,
> +}:
> +
> +let
> +  googleapis = fetchFromGitHub {
> +    owner = "googleapis";
> +    repo = "googleapis";
> +    rev = "master";

We must use a tag or commit here
