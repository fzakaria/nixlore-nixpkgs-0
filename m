From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init darwin at 10.9.6.2
Date: Sat, 20 Dec 2025 02:47:50 +0000
Message-ID: <454489.rc2636728168@nixpkgs.nixlore.dev>
In-Reply-To: <454489.rc2633015737@nixpkgs.nixlore.dev>
References: <454489@nixpkgs.nixlore.dev> <454489.rc2633015737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454489#discussion_r2636728168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -29,113 +34,71 @@
> [...]
> +
> +      fetchurl
> +      stdenvNoCC
> +      undmg
> +      ;
> +  }
> +else
> +  import ./linux.nix {

Interesting 🤔 that seems to work. I did absolutely not expect that.
