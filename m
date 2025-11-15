From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sat, 15 Nov 2025 23:09:26 +0000
Message-ID: <459868.rc2530414769@nixpkgs.nixlore.dev>
In-Reply-To: <459868.patch.4cdc11093181@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.patch.4cdc11093181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2530414769
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -167,6 +167,13 @@ lib.mapAttrs mkLicense (
>        fullName = "Apache License 2.0";
>      };
>  
> +    babble = {

I'm not 100% sure on this, but should it be `babble1` and have the URL point to a specific commit? Just incase it ever updates.

Again, not 100% sure about this as some licenses include the version number, while others don't...
