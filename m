From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] localstack: 4.13.0 -> 2026.8.2
Date: Mon, 09 Nov 2026 17:04:57 +0000
Message-ID: <582741.rc4515553893@nixpkgs.nixlore.dev>
In-Reply-To: <582741.rc4501618485@nixpkgs.nixlore.dev>
References: <582741@nixpkgs.nixlore.dev> <582741.rc4501618485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582741#discussion_r4515553893
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -1,26 +1,23 @@
> [...]
>    };
>  
> -  build-system = with python3.pkgs; [
> -    setuptools
> -    setuptools-scm
> -  ];
> -
>    propagatedBuildInputs = with python3.pkgs; [

Will do, thanks.
