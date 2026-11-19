From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 11:06:23 +0000
Message-ID: <589604.c7007311347@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7007311347
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could do something like `services.nextcloud.appstoreEnable` and `services.nextcloud.extraApps` if Pelican supports installing plugins via artisan; we would just run the artisan commands to set up the plugins during setup and then have the plugin installer be disabled inside the panel. This might be something worth discussing with the upstream maintainers.

That is a solution I have been thinking of, that of setting up a way to install plugins semi-declaratively. Having a separate `plugins.enableStore` option would be good too I think.

And yeah, there are in fact artisan commands to manage plugins with, `p:plugin:install` etc. but I think they need to be downloaded to the plugins directory first though as there is no command to download plugins, only to install/uninstall ones that have been downloaded/added in the panel.
