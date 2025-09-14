From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: init at 4.91.0
Date: Sun, 14 Sep 2025 22:14:00 +0000
Message-ID: <440997.rc2347609969@nixpkgs.nixlore.dev>
In-Reply-To: <440997.patch.2ad222af310a@nixpkgs.nixlore.dev>
References: <440997@nixpkgs.nixlore.dev> <440997.patch.2ad222af310a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440997#discussion_r2347609969
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2771,6 +2771,8 @@ let
>            };
>          };
>  
> +      kilocode.Kilo-Code = callPackage ./kilocode.Kilo-Code { };

Please name it with lowercase. 
All in all lgtm
