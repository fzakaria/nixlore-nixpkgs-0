From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/services: expose portable service lib as `lib.services`
Date: Sun, 30 Aug 2026 19:21:23 +0000
Message-ID: <507052.rc3890299421@nixpkgs.nixlore.dev>
In-Reply-To: <507052.rc3737243699@nixpkgs.nixlore.dev>
References: <507052@nixpkgs.nixlore.dev> <507052.rc3737243699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507052#discussion_r3890299421
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/lib.nix b/lib/services/lib.nix
> @@ -103,17 +95,14 @@ rec {
>    */
>    configure =
>      {
> -      serviceManagerPkgs,
> +      baseModules ? [ ],

thanks for notifying i'd forgotten about this @eveeifyeve, i addressed it now
