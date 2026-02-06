From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smithy-cli: init at version 1.67.0
Date: Fri, 06 Feb 2026 13:47:19 +0000
Message-ID: <486815.rc2774236913@nixpkgs.nixlore.dev>
In-Reply-To: <486815.patch.ccfdecd136ba@nixpkgs.nixlore.dev>
References: <486815@nixpkgs.nixlore.dev> <486815.patch.ccfdecd136ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486815#discussion_r2774236913
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  fetchzip,
> +  jdk17,
> +  testers,
> +  runCommand,
> +  writeText,
> +}:
> +
> +let

I believe it could be easily put into mkDerivation as it could be overrided.
