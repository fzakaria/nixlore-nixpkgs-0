From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Fri, 02 Jan 2026 14:21:14 +0000
Message-ID: <470256.rc2657799821@nixpkgs.nixlore.dev>
In-Reply-To: <470256.rc2637118270@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.rc2637118270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2657799821
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -32,6 +31,26 @@ in
>        description = "Whether to open the firewall for the specified port.";
>      };
>  
> +    user = lib.mkOption {

Done, tho do note this seems to be pretty standard among nixos modules. From what I've seen, no services create the users if you set the name to anything but null or whatever they use as default.
