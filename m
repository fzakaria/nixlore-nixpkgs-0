From: "zSuperx" <zSuperx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Sat, 03 Jan 2026 04:14:09 +0000
Message-ID: <472353.rc2658702403@nixpkgs.nixlore.dev>
In-Reply-To: <472353.rc2654821521@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev> <472353.rc2654821521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#discussion_r2658702403
X-GitHub-Login: zSuperx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bore/server-options.nix b/nixos/modules/services/networking/bore/server-options.nix
> @@ -47,8 +47,7 @@ in
>        default = config.bind-addr;
>        defaultText = "bind-addr";
>        description = ''
> -        IP address where tunnels will listen on, defaults to value of
> -        `services.bore.servers.<name>.bind-addr`.
> +        IP address where tunnels will listen on, defaults to value of `services.bore.servers.<name>.bind-addr`.

I made this change to adhere to 1 sentence per line. Let me know if I should revert this.
