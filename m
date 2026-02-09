From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 16:09:37 +0000
Message-ID: <488014.rc2783483741@nixpkgs.nixlore.dev>
In-Reply-To: <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2783483741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix

Where is the extensive logic in this file tested?

I like to put a comment like
```nix
# Tests in:
#   ../tests/foo.nix
```
and then in that file I put, also at the top:
```nix
# Run with:
#   nix-instantiate path/to/foo.nix
```
