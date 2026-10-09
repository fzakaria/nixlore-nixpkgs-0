From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Fri, 09 Oct 2026 15:59:35 +0000
Message-ID: <568163.rc4232052907@nixpkgs.nixlore.dev>
In-Reply-To: <568163.rc4172801834@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev> <568163.rc4172801834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163#discussion_r4232052907
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix

If you go with a patch in here, then it should either be a local copy or a stable commit of upstream's repo. Linking the PR number is not stable, once you push to that PR again, the hash will fail.

Using the commit hash of that is *somewhat* stable, because GitHub effectively does not clean up orphaned commits after a rebase, but IIRC the contribution guidelines still suggest not to do that, but only fetch patches from already-merged PRs instead.

Thus, I suggest to go with a substitute `--replace-fail` here.
