From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Tue, 23 Sep 2025 20:04:08 +0000
Message-ID: <444470.rc2373329447@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369695186@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369695186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2373329447
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "cocom";
> +  version = "0.996";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/cocom/git";
> +    sha256 = "sha256-utLafkznMC4LrZgF6vKehtIGMwNMwLP9M9Nwu/RyWio=";
> +    rev = "64ee80224aa13f9944d439f3f90862ca76158705";
> +  };

I'm not sure what to do with this.  The commit being used happens to be HEAD in the old sourceforge repo, but I can't find anything linking it to a release.  There's a 0.996 tarball, but that looks quite different and probably older.

The new repo has no releases as far as I can tell.
