From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 16:59:57 +0000
Message-ID: <461021.rc2550415323@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549637442@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549637442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550415323
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8121,6 +8123,10 @@ self: super: with self; {
>  
>    langgraph-checkpoint = callPackage ../development/python-modules/langgraph-checkpoint { };
>  
> +  langgraph-checkpoint-mongodb =

We add new packages all the time even if nothing else depends on them yet.
