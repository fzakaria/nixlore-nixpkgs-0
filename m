From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: remove deprecated `stdenv` argument compatibility layer
Date: Thu, 08 Oct 2026 21:32:03 +0000
Message-ID: <570872.rc4224350295@nixpkgs.nixlore.dev>
In-Reply-To: <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
References: <570872@nixpkgs.nixlore.dev> <570872.patch.888ebaf05705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570872#discussion_r4224350295
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
> @@ -61,46 +56,6 @@ let
>        );
>      };
>  
> -  overrideStdenvCompat =

Great to see this gone
