From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fair-async-rlock: init at 1.0.7
Date: Wed, 04 Nov 2026 15:49:53 +0000
Message-ID: <582904.rc4469792760@nixpkgs.nixlore.dev>
In-Reply-To: <582904.rc4468516537@nixpkgs.nixlore.dev>
References: <582904@nixpkgs.nixlore.dev> <582904.rc4468516537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582904#discussion_r4469792760
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "fair_async_rlock" ];
> +
> +  meta = {
> +    description = "Fair, reentrant asynchronous read-write lock";
> +    homepage = "https://github.com/Joshuaalbert/FairAsyncRLock";
> +    # The classifiers claim Apache-2.0, but the LICENSE file is MIT.

Opened Joshuaalbert/FairAsyncRLock#30 and linked it from the comment.
