From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: allocate less when merging modules
Date: Thu, 22 Oct 2026 09:40:02 +0000
Message-ID: <577256.rc4346786750@nixpkgs.nixlore.dev>
In-Reply-To: <577256.patch.2879df53b88d@nixpkgs.nixlore.dev>
References: <577256@nixpkgs.nixlore.dev> <577256.patch.2879df53b88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256#discussion_r4346786750
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -868,6 +855,15 @@ let
>          ) checkedConfigs
>        );
>  
> +      # push down the properties of the definitions of a loc that is not an option

definitions "of a loc" is a bit weird.
Probably makes sense from the perspective of the optimization but I find this some very strange framing for this otherwise simple function.
