From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Mon, 10 Nov 2025 04:14:31 +0000
Message-ID: <459764.rc2508658874@nixpkgs.nixlore.dev>
In-Reply-To: <459764.r3440728673@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev> <459764.r3440728673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#discussion_r2508658874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/telegram-delete-all-messages/default.nix b/pkgs/applications/misc/telegram-delete-all-messages/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "telegram-delete-all-messages";
> +  version = "0.1.0";

Upstream doesn't yet have a versioning scheme, this should be `0-unstable-yyyy-mm-dd` instead.  An alternative is to request the upstream to tag a commit so we can pin it here.
