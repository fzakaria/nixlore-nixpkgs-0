From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: init at 4.91.0
Date: Mon, 15 Sep 2025 09:51:54 +0000
Message-ID: <440997.rc2348460262@nixpkgs.nixlore.dev>
In-Reply-To: <440997.rc2347609969@nixpkgs.nixlore.dev>
References: <440997@nixpkgs.nixlore.dev> <440997.rc2347609969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440997#discussion_r2348460262
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2771,6 +2771,8 @@ let
>            };
>          };
>  
> +      kilocode.Kilo-Code = callPackage ./kilocode.Kilo-Code { };

No, this should not be lowercase.
See here https://marketplace.visualstudio.com/items?itemName=kilocode.Kilo-Code

> Unique Identifier | kilocode.Kilo-Code

The exact name is not lowercase.
