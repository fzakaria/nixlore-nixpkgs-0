From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.aotriton: 0.11.1b -> 0.12b (fix rocm torch builds)
Date: Mon, 28 Sep 2026 13:05:27 +0000
Message-ID: <562330.rc4122468767@nixpkgs.nixlore.dev>
In-Reply-To: <562330.rc4121882845@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev> <562330.rc4121882845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330#discussion_r4122468767
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
> @@ -1,5 +1,5 @@
>  {
> -  stdenv,
> +  gcc15Stdenv,

If this context helps: at the moment 15 -> 16 is a staging/staging-next change. This holds back that change for torch rather than something worse like flipping it for users on unstable.
