From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/actual: Fix access denied errors by exposing user, group and dataDir options
Date: Sat, 20 Dec 2025 13:31:46 +0000
Message-ID: <470256.rc2637118270@nixpkgs.nixlore.dev>
In-Reply-To: <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev> <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256#discussion_r2637118270
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
> @@ -32,6 +31,26 @@ in
>        description = "Whether to open the firewall for the specified port.";
>      };
>  
> +    user = lib.mkOption {

Can you add a comment on user and group to inform that these need to be created manually?
