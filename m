From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Wed, 07 Jan 2026 19:28:25 +0000
Message-ID: <472113.rc2669806618@nixpkgs.nixlore.dev>
In-Reply-To: <472113.r3636474000@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.r3636474000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2669806618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tribler.md b/nixos/modules/services/web-apps/tribler.md
> @@ -0,0 +1,66 @@
> [...]
> +  * This is blank by default. The tribler program on its own generates a random string. It is used as authentication to the API, but if set you will need to add `?key=<yourkey>` to the url used to access the web-gui.
> +  * Example: If your key is `12345abcdef` then the default url to access the web-gui will be: `http://localhost:10099/ui/#downloads/all?key=12345abcdef`
> +* `user`
> +  * The user that the program will run as. Default is `tribler`. The user will be created if its `tribler`. If set to a user that is not `tribler` then you will have to create the user outside the service.
> +* `group`
> +  * The group that the program will run as. Default is `tribler`. The group will be created if its `tribler`. If set to a group that is not `tribler` then you will have to create the group outside the service.
> +* `openFirewall`
> +  * If true this will open the `port` in the firewall. Default is false.

We duplicate the doc here which is IMO bad as both things need to be held in sync.
