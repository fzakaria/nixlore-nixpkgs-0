From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 17:39:49 +0000
Message-ID: <461021.rc2550514478@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2549637442@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2549637442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2550514478
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8121,6 +8123,10 @@ self: super: with self; {
>  
>    langgraph-checkpoint = callPackage ../development/python-modules/langgraph-checkpoint { };
>  
> +  langgraph-checkpoint-mongodb =

Sorry if I was being too pedantic. I was just trying to go by [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/92cb3e4ffbb4b17a56f4840d60c8c50ffe069d66/pkgs/README.md#quick-start-to-adding-a-package) which states:

> - Library packages should have at least one dependent. If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check. If it is not possible to package the dependent, a minimal test program should be added to passthru.tests.

Again, sorry. I'm trying my best here. This is probably the largest PR I've reviewed so far for nixpkgs.
