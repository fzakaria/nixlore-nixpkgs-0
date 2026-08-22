From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm-metal: init at 0.3.0-unstable-2026-08-24
Date: Sat, 22 Aug 2026 20:56:57 +0000
Message-ID: <553128.rc3836997740@nixpkgs.nixlore.dev>
In-Reply-To: <553128.rc3813979513@nixpkgs.nixlore.dev>
References: <553128@nixpkgs.nixlore.dev> <553128.rc3813979513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553128#discussion_r3836997740
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -22174,6 +22176,182 @@ self: super: with self; {
>  
>    vllm = callPackage ../development/python-modules/vllm { };
>  
> +  vllm-metal =

As mentioned in the PR description, I will tidy up most of that by fixing these derivations directly then we will see if it warrants its own file.

In case it does still need its own file, where should it be?
