From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] memos: 0.25.3 -> 0.26.2
Date: Sun, 19 Apr 2026 10:48:48 +0000
Message-ID: <510707.rc3106701959@nixpkgs.nixlore.dev>
In-Reply-To: <510707.patch.dfd5c0bd50b0@nixpkgs.nixlore.dev>
References: <510707@nixpkgs.nixlore.dev> <510707.patch.dfd5c0bd50b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510707#discussion_r3106701959
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
> @@ -67,6 +63,8 @@ buildGoModule {
>      ];
>    };
>  
> +  doCheck = false;

Might want to comment on why disabling checks on this one, just to be sure
