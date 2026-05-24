From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sun, 24 May 2026 13:29:13 +0000
Message-ID: <510698.rc3294712071@nixpkgs.nixlore.dev>
In-Reply-To: <510698.patch.e29bf2412b03@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.patch.e29bf2412b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3294712071
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1598,6 +1598,28 @@ let
>      inherit priority content;
>    };
>  
> +  /**
> +    Apply a function to the value inside a definition,

Nit: Active voice :)
