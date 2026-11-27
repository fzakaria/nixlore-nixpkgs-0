From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Fri, 27 Nov 2026 23:58:42 +0000
Message-ID: <514753.rc4724497350@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc4710379955@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc4710379955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r4724497350
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -34,6 +34,7 @@ let
>          vscodeExtPublisher,
>          vscodeExtName,
>          vscodeExtUniqueId,
> +        executableConfig ? { },

Done in https://github.com/NixOS/nixpkgs/compare/38bd500eeaae18dc5c27b5f7d1f537c34dec0983..9922d9fbfa63c80c3f86eb463c3e8836584df0b1, https://github.com/NixOS/nixpkgs/compare/9922d9fbfa63c80c3f86eb463c3e8836584df0b1..0df03c30537e1a48127a2bb7273ec0fb5c6cadce and https://github.com/NixOS/nixpkgs/compare/0df03c30537e1a48127a2bb7273ec0fb5c6cadce..31136e67ca963ee67dd8e6997df0c3d5758242ac
