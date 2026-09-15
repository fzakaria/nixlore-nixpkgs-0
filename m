From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 16.0.0 -> 16.1.0
Date: Tue, 15 Sep 2026 11:20:17 +0000
Message-ID: <563255.rc4014991914@nixpkgs.nixlore.dev>
In-Reply-To: <563255.rc4013769498@nixpkgs.nixlore.dev>
References: <563255@nixpkgs.nixlore.dev> <563255.rc4013769498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563255#discussion_r4014991914
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
> @@ -1,68 +1,49 @@
> [...]
> -    # to retrieve the commit SHA, and remove the directory afterwards,
> -    # since it is not needed after that.
> -    leaveDotGit = true;
> -    postFetch = ''
> -      cd "$out"
> -      git rev-parse --short HEAD > $out/COMMIT
> -      find "$out" -name .git -print0 | xargs -0 rm -rf
> -    '';

reverted
