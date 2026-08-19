From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm-metal: init at 0.3.0-unstable-2026-08-24
Date: Wed, 19 Aug 2026 14:39:55 +0000
Message-ID: <553128.rc3813979513@nixpkgs.nixlore.dev>
In-Reply-To: <553128.patch.88cf169722b5@nixpkgs.nixlore.dev>
References: <553128@nixpkgs.nixlore.dev> <553128.patch.88cf169722b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553128#discussion_r3813979513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22174,6 +22176,182 @@ self: super: with self; {
>  
>    vllm = callPackage ../development/python-modules/vllm { };
>  
> +  vllm-metal =

This cannot life in this file and needs its own
