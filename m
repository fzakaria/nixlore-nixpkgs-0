From: "kanywst" <kanywst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] y509: init at 1.15.0
Date: Wed, 09 Sep 2026 09:29:48 +0000
Message-ID: <559182.c5599618661@nixpkgs.nixlore.dev>
In-Reply-To: <559182@nixpkgs.nixlore.dev>
References: <559182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559182#issuecomment-5599618661
X-GitHub-Login: kanywst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patience. Rebased onto current master, which clears the conflict in `maintainer-list.nix`, and bumped to 1.1.1 since two releases have landed while this sat.

1.1.1 adds STARTTLS for ftp, ldap and mysql, and bounds what a hostile server can make the STARTTLS readers allocate. `go.mod` and `go.sum` are unchanged since 1.0.4, so `vendorHash` is untouched.

`nix-build -A y509` passes on aarch64-darwin, and `versionCheckPhase` reports 1.1.1. Still two commits.
