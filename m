From: "dark-siders" <dark-siders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Wed, 04 Nov 2026 17:55:03 +0000
Message-ID: <575244.rc4471228657@nixpkgs.nixlore.dev>
In-Reply-To: <575244.rc4442868022@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev> <575244.rc4442868022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#discussion_r4471228657
X-GitHub-Login: dark-siders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portprotonqt/package.nix b/pkgs/by-name/po/portprotonqt/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  pname = "portprotonqt";
> +  version = "1.5.0";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitea {
> +    domain = "git.linux-gaming.ru";

Done, switched to Github mirror
