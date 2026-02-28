From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.mypyllant: 0.9.11 -> 0.9.12
Date: Sat, 28 Feb 2026 15:58:52 +0000
Message-ID: <495118.rc2867596252@nixpkgs.nixlore.dev>
In-Reply-To: <495118.rc2867262283@nixpkgs.nixlore.dev>
References: <495118@nixpkgs.nixlore.dev> <495118.rc2867262283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495118#discussion_r2867596252
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix b/pkgs/servers/home-assistant/custom-components/mypyllant/package.nix
> @@ -19,15 +19,17 @@
> [...]
>      owner = "signalkraft";
>      repo = "mypyllant-component";
>      tag = "v${version}";
> -    hash = "sha256-wkUz5pPO50yfWbZBa+Z+9WKIZKCJhJVn8/HlzZwSZVY=";
> +    hash = "sha256-vXzcVua2cGQXXeug6Zy4AAeTok+BLH5k+krq3UBuQjw=";
>    };
>  
> +  ignoreVersionRequirement = [ "myPyllant" ];

Great, yes, it would be awesome if @r-ryantm could upgrade both at the same time.

In the meantime, I removed `ignoreVersionRequirement`.
