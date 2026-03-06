From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Fri, 06 Mar 2026 05:58:09 +0000
Message-ID: <488014.c4009775318@nixpkgs.nixlore.dev>
In-Reply-To: <488014@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#issuecomment-4009775318
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causing CI Failures.
```
2026-03-06T05:53:30.3969080Z        error: attribute 'maintainers' missing
2026-03-06T05:53:30.3969623Z        at /home/runner/work/nixpkgs/nixpkgs/nixpkgs/trusted-pinned/nixos/modules/services/display-managers/dms-greeter.nix:297:22:
2026-03-06T05:53:30.3970150Z           296|
2026-03-06T05:53:30.3970393Z           297|   meta.maintainers = lib.teams.danklinux.maintainers;
2026-03-06T05:53:30.3970697Z              |                      ^
```
