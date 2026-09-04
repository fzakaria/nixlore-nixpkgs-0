From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Fri, 04 Sep 2026 21:12:15 +0000
Message-ID: <558890.rc3937915615@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.3ad6957249d8@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.3ad6957249d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3937915615
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/ags_1/package.nix b/pkgs/by-name/ag/ags_1/package.nix
> @@ -14,12 +14,11 @@
> [...]
>    upower,
> -  typescript,
> +  typescript_5,
>    wrapGAppsHook3,
>    linux-pam,
>    nix-update-script,
>  }:
> -

And indeed, these unrelated changes need to be removed from each commit.
