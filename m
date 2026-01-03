From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Sat, 03 Jan 2026 16:43:59 +0000
Message-ID: <436966.rc2659019411@nixpkgs.nixlore.dev>
In-Reply-To: <436966.patch.8cf912739c6f@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.patch.8cf912739c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2659019411
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  acpica-tools,
> +  ethtool,
> +  libdisplay-info,
> +}:
> +
> +let
> +  version = "0.2.8";
> +in

use `buildPythonApplication rec {` instead
