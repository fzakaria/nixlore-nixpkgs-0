From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tribler: init module
Date: Thu, 08 Jan 2026 14:43:00 +0000
Message-ID: <472113.rc2672633035@nixpkgs.nixlore.dev>
In-Reply-To: <472113.rc2669806618@nixpkgs.nixlore.dev>
References: <472113@nixpkgs.nixlore.dev> <472113.rc2669806618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472113#discussion_r2672633035
X-GitHub-Login: JollyDevelopment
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

i'm not sure what you mean? It looked to me that the .md file is what gets incorporated in the nixos manual, so my assumption is that the content of the .md would be used to provide an expanded explanation of the service/settings and what they are supposed to contain. 

If i'm wrong I can remove the .md?
