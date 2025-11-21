From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Fri, 21 Nov 2025 12:38:49 +0000
Message-ID: <461021.rc2549637442@nixpkgs.nixlore.dev>
In-Reply-To: <461021.patch.fc3a6f76fe0f@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.patch.fc3a6f76fe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2549637442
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

Why are we adding langgraph-checkpoint-mongodb and langgraph-store-mongodb when they have no consumers? 🤔

If they are actually unrelated to the rest of this PR and you still want to add them, can you maybe do that in a separate PR, so that we don't unnecessarily bloat the scope of this one?
