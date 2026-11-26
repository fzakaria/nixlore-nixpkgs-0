From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-utils.buildVscode{,Marketplace}Extension: add drv arg `defaultConfig` for setting the default value of a extension config to a package's `meta.mainProgram` or arbitary value
Date: Thu, 26 Nov 2026 16:24:41 +0000
Message-ID: <514753.rc4711076963@nixpkgs.nixlore.dev>
In-Reply-To: <514753.rc4710379955@nixpkgs.nixlore.dev>
References: <514753@nixpkgs.nixlore.dev> <514753.rc4710379955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514753#discussion_r4711076963
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -34,6 +34,7 @@ let
>          vscodeExtPublisher,
>          vscodeExtName,
>          vscodeExtUniqueId,
> +        executableConfig ? { },

i feel like this is considerably out of scope, and i'm not sure how many packages in nixpkgs right now would even make use of that
