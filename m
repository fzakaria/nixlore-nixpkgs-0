From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.wgsl-analyzer.wgsl-analyzer: init at 0.10.178
Date: Sun, 20 Jul 2025 06:32:34 +0000
Message-ID: <425915.rc2217628908@nixpkgs.nixlore.dev>
In-Reply-To: <425915.rc2217587968@nixpkgs.nixlore.dev>
References: <425915@nixpkgs.nixlore.dev> <425915.rc2217587968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425915#discussion_r2217628908
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  vscode-utils,
> +  jq,
> +  moreutils,
> +  wgsl-analyzer,
> +  setDefaultServerPath ? true,

Yes, 1 extension out of ... ? This flag doesn't need to be there actually, it's useless.

So, yes, please remove it.
