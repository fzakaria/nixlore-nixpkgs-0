From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: 2.6.0 -> 2.7.0
Date: Tue, 17 Nov 2026 10:04:25 +0000
Message-ID: <587595.rc4598019566@nixpkgs.nixlore.dev>
In-Reply-To: <587595@nixpkgs.nixlore.dev>
References: <587595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587595#discussion_r4598019566
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-ide/package.nix b/pkgs/by-name/an/antigravity-ide/package.nix
> @@ -74,4 +75,20 @@ buildVscode {
>        schembriaiden
>      ];
>    };
> -}
> +}).overrideAttrs

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs

while i think its ok as is, the alternative is to applyPatches to src
