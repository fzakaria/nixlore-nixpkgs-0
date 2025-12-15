From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 19:33:44 +0000
Message-ID: <470684.rc2620591013@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2618479388@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2618479388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2620591013
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  fetchgit,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rtl-wmbus";
> +  version = "d2be82c";

I prefixed `version` with a `0-`. I'm open for better ideas, right now I do not see any
