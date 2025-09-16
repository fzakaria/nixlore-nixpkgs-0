From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.kilocode.kilo-code: init at 4.91.0
Date: Tue, 16 Sep 2025 07:58:27 +0000
Message-ID: <440997.rc2351327817@nixpkgs.nixlore.dev>
In-Reply-To: <440997.rc2347609969@nixpkgs.nixlore.dev>
References: <440997@nixpkgs.nixlore.dev> <440997.rc2347609969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440997#discussion_r2351327817
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2771,6 +2771,8 @@ let
>            };
>          };
>  
> +      kilocode.Kilo-Code = callPackage ./kilocode.Kilo-Code { };

The current documentation requires lowercase. https://github.com/NixOS/nixpkgs/blob/64334fda8d632bec7c80c9bef668ad9633a8dd64/pkgs/applications/editors/vscode/extensions/README.md?plain=1#L5
