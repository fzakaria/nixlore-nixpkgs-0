From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313.pkgs.signalbot: init at 0.19.1
Date: Thu, 09 Jul 2026 14:36:42 +0000
Message-ID: <444104.rc3552451986@nixpkgs.nixlore.dev>
In-Reply-To: <444104.patch.d845aacef9ba@nixpkgs.nixlore.dev>
References: <444104@nixpkgs.nixlore.dev> <444104.patch.d845aacef9ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444104#discussion_r3552451986
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16707,6 +16707,8 @@ self: super: with self; {
>  
>    sievelib = callPackage ../development/python-modules/sievelib { };
>  
> +  signalbot = callPackage ../development/python-modules/signalbot { };

There is a merge conflict here
