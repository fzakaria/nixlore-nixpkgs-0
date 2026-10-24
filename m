From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: allocate less when merging modules
Date: Sat, 24 Oct 2026 11:21:45 +0000
Message-ID: <577256.rc4366969001@nixpkgs.nixlore.dev>
In-Reply-To: <577256.rc4351235392@nixpkgs.nixlore.dev>
References: <577256@nixpkgs.nixlore.dev> <577256.rc4351235392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256#discussion_r4366969001
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -868,6 +855,15 @@ let
>          ) checkedConfigs
>        );
>  
> +      # push down the properties of the definitions of a loc that is not an option
> +      pushDownDefinitions = concatMap (

Good idea, moved it up
