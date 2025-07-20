From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.wgsl-analyzer.wgsl-analyzer: init at 0.10.178
Date: Sun, 20 Jul 2025 06:19:32 +0000
Message-ID: <425915.rc2217612309@nixpkgs.nixlore.dev>
In-Reply-To: <425915.rc2217587968@nixpkgs.nixlore.dev>
References: <425915@nixpkgs.nixlore.dev> <425915.rc2217587968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425915#discussion_r2217612309
X-GitHub-Login: timon-schelling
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

What do you mean. That option is meant to be used by users that want to disable the default server patch. I have set a default value of true because applying the patch is a senceable default.
