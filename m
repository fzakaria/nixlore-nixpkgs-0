From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/3proxy: use systemd LoadCredential with DynamicUser for usersFile
Date: Mon, 23 Nov 2026 15:34:45 +0000
Message-ID: <591669.rc4667996918@nixpkgs.nixlore.dev>
In-Reply-To: <591669.rc4667667624@nixpkgs.nixlore.dev>
References: <591669@nixpkgs.nixlore.dev> <591669.rc4667667624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591669#discussion_r4667996918
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/3proxy.nix b/nixos/tests/3proxy.nix
> @@ -146,6 +144,7 @@
>            3128
>            9999
>          ];
> +        environment.etc."3proxy.passwd".text = "admin:CR:$1$.GUV4Wvk$WnEVQtaqutD9.beO5ar1W/";

Got it.  Thank you.  :pray:
