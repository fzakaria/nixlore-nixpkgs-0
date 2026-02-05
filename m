From: "2gibbert" <2gibbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.drag: init at 0-unstable-2025-08-29
Date: Thu, 05 Feb 2026 18:33:28 +0000
Message-ID: <487240.rc2770567637@nixpkgs.nixlore.dev>
In-Reply-To: <487240.rc2770282014@nixpkgs.nixlore.dev>
References: <487240@nixpkgs.nixlore.dev> <487240.rc2770282014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487240#discussion_r2770567637
X-GitHub-Login: 2gibbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/drag/default.nix b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  mkYaziPlugin,
> +}:
> +mkYaziPlugin {
> +  pname = "drag.yazi";
> +  version = "0-unstable-2025-08-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "Joao-Queiroga/";

TY! I didn't notice that one
