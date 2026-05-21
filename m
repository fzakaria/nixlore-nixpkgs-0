From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-claude: init at 2.7.2
Date: Thu, 21 May 2026 03:01:43 +0000
Message-ID: <479428.rc3278389540@nixpkgs.nixlore.dev>
In-Reply-To: <479428.patch.8db9c2a5409e@nixpkgs.nixlore.dev>
References: <479428@nixpkgs.nixlore.dev> <479428.patch.8db9c2a5409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479428#discussion_r3278389540
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-claude/package.nix b/pkgs/by-name/au/auto-claude/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +  nix-update-script,
> +}:
> +let
> +  pname = "auto-claude";
> +  version = "2.7.2";

please bump to [2.7.6](https://github.com/AndyMik90/Aperant/releases/tag/v2.7.6) and fixup into a single package init commit
