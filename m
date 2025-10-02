From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.rako: init at 0.0.6
Date: Thu, 02 Oct 2025 11:11:50 +0000
Message-ID: <447283.rc2398367906@nixpkgs.nixlore.dev>
In-Reply-To: <447283.patch.ad70a1499be9@nixpkgs.nixlore.dev>
References: <447283@nixpkgs.nixlore.dev> <447283.patch.ad70a1499be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447283#discussion_r2398367906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15565,6 +15565,8 @@ self: super: with self; {
>  
>    radon = callPackage ../development/python-modules/radon { };
>  
> +  rakopy = callPackage ../development/python-modules/rakopy { };

The attributes should be sorted alphabetically.
