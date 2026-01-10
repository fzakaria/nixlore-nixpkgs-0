From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Sat, 10 Jan 2026 23:32:35 +0000
Message-ID: <472113.rc2679067184@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669806618@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669806618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2679067184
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

Yes, the file ends up in the manual and is for additional documentation or setup instructions or special setups or so. The options themselves are on search.nixos.org alone.
