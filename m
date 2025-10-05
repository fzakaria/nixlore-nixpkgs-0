From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 05 Oct 2025 04:05:07 +0000
Message-ID: <440513.rc2404262906@nixpkgs.nixlore.dev>
In-Reply-To: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev> <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#discussion_r2404262906
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/gunicorn/default.nix b/nixos/modules/services/web-servers/gunicorn/default.nix
> @@ -0,0 +1,121 @@
> +{

I really think this should be it's own PR... It sucks a bit to split it when one PR depends on the other, meaning one kinda have to wait for the other. But I think it would be good to have some more eyes on gunicorn in particular, because it will be used by other modules around in nixpkgs.

In the meanwhile, maybe it would be possible to have uwsgi host otterwiki instead if you don't want to wait? There's already a reasonably fleshed out module for uwsgi, and I think it has everything you need.
