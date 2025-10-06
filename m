From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] aspell: Move to by-name, refactor, add withDicts helper
Date: Mon, 06 Oct 2025 16:58:53 +0000
Message-ID: <444755.rc2407464115@nixpkgs.nixlore.dev>
In-Reply-To: <444755.rc2407402613@nixpkgs.nixlore.dev>
References: <444755@nixpkgs.nixlore.dev> <444755.rc2407402613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444755#discussion_r2407464115
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aspell/package.nix b/pkgs/by-name/as/aspell/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  ncurses,
> +  bash,
> +
> +  # for tests
> +  glibc,
> +  testers,
> +
> +  searchNixProfiles ? true,

I'm not sure, it's mainly here for compatibility
