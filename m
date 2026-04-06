From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud33Packages.apps.memories: init at 8.0.1
Date: Mon, 06 Apr 2026 17:33:09 +0000
Message-ID: <507327.rc3040729777@nixpkgs.nixlore.dev>
In-Reply-To: <507327.patch.5b7a8fdc5bd1@nixpkgs.nixlore.dev>
References: <507327@nixpkgs.nixlore.dev> <507327.patch.5b7a8fdc5bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507327#discussion_r3040729777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -13,11 +13,12 @@
>  let
>    latestVersionForNc = {
>      "31" = {
> -      version = "7.8.2";
> -      appHash = "sha256-O59G5kUkYlYxr8p/vEqs3LqLRKJZbeEgDhdY5eHfnZg=";
> -      srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
> +      version = "8.0.1";

8.0.0 only support nc 33, so for 32 we need to keep 7.8.2, but the entry for nc 31 can go, that got already dropped
