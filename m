From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Fri, 10 Jul 2026 09:26:25 +0000
Message-ID: <540256.rc3557824698@nixpkgs.nixlore.dev>
In-Reply-To: <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev> <540256.patch.246189d433c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#discussion_r3557824698
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immichframe.nix b/nixos/tests/web-apps/immichframe.nix
> @@ -1,10 +1,18 @@
> [...]
>    apiKeyFile = "/tmp/immich-api.key";
>    customInterval = 5;
> +  user = "alice";
>  in
>  {
>    name = "immichframe";
>  
> +  meta.maintainers = with lib.maintainers; [ numinit ];

Added myself since I wrote part of this, LMK if anyone else wants added
