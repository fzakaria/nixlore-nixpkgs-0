From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 27 Aug 2026 18:40:29 +0000
Message-ID: <556957.rc3874809136@nixpkgs.nixlore.dev>
In-Reply-To: <556957.rc3873099192@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.rc3873099192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r3874809136
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  materia-theme,
> +}:
> +materia-theme.overrideAttrs (oldAttrs: {
> +  pname = "materia-theme-transparent";
> +  version = "0-unstable-2021-03-22";
> +  strictDeps = true;
> +
> +  __structuredAttrs = true;

Why? We want these now for all new packages, there's a CI lint that enforces that too.
