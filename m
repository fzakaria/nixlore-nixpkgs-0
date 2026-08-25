From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-async: init at 2.1.0, aeventkit: init at 2.1.0
Date: Tue, 25 Aug 2026 23:05:51 +0000
Message-ID: <554478.rc3858236724@nixpkgs.nixlore.dev>
In-Reply-To: <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev> <554478.patch.7dfd6f925c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478#discussion_r3858236724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ib-async/default.nix b/pkgs/development/python-modules/ib-async/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    nest-asyncio
> +    tzdata_2025_3
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Python sync/async framework for Interactive Brokers API";

This is missing license and homepage.
