From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nuitka: 2.8.10 -> 4.1.2
Date: Fri, 17 Apr 2026 22:04:57 +0000
Message-ID: <478976.rc3103539584@nixpkgs.nixlore.dev>
In-Reply-To: <478976.patch.3ec65b00fd09@nixpkgs.nixlore.dev>
References: <478976@nixpkgs.nixlore.dev> <478976.patch.3ec65b00fd09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478976#discussion_r3103539584
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nuitka/default.nix b/pkgs/development/python-modules/nuitka/default.nix
> @@ -1,35 +1,51 @@
> [...]
>    };
>  
>    build-system = [
>      setuptools
> -    wheel
>    ];
>  
>    dependencies = [

How's this list generated, from the addInlineCopy calls?
