From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Sun, 19 Jul 2026 01:29:16 +0000
Message-ID: <540256.rc3609569768@nixpkgs.nixlore.dev>
In-Reply-To: <540256.rc3609567191@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev> <540256.rc3609567191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#discussion_r3609569768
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
> +  meta.maintainers = with lib.maintainers; [ numinit jfly ];

Yep, just hit it with a nixfmt, should be good now
