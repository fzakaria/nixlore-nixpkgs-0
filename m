From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Wed, 24 Sep 2025 00:11:04 +0000
Message-ID: <444436.rc2373726143@nixpkgs.nixlore.dev>
In-Reply-To: <444436.rc2365722699@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev> <444436.rc2365722699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#discussion_r2373726143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ncurses,
> +  tinyxxd,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cdvd";
> +  version = "Linux";

Yes, I was thinking about that.  Should I just pin the latest commit instead?
