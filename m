From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Tue, 13 Jan 2026 11:33:47 +0000
Message-ID: <471712.rc2686011796@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2682826427@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2682826427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2686011796
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ruby
> +    klayout
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "librelane";
> +    repo = "librelane";
> +    rev = "f47ad8e8ef8d2abd648c79e4b7e32568f20951ea";

I used `rev = finalAttrs.rev;` instead of tag since we are using the latest commit from the dev branch, not the tagged version.
