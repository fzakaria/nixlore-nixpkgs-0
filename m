From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: let it find zed-editor
Date: Mon, 23 Feb 2026 12:03:28 +0000
Message-ID: <493253.rc2840502154@nixpkgs.nixlore.dev>
In-Reply-To: <493253@nixpkgs.nixlore.dev>
References: <493253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493253#discussion_r2840502154
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -346,7 +346,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        GaetanLepage
>        niklaskorz
>      ];
> -    mainProgram = "zeditor";
> +    mainProgram = executableName;

Maybe split it into another PR. This PR is for opencode, not for zed
