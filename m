From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: clean up 'meta = with' pattern
Date: Mon, 06 Oct 2025 04:14:35 +0000
Message-ID: <443046.c3369859797@nixpkgs.nixlore.dev>
In-Reply-To: <443046@nixpkgs.nixlore.dev>
References: <443046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443046#issuecomment-3369859797
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status of this PR:

- base `refactor-tractor` infrastructure, with auto-fix enabled: https://github.com/technowledgy/refactor-tractor/pull/14 (waiting)
- `nixd` support for nixpkgs-based variable resolution: https://github.com/nix-community/nixd/pull/719 (need review);
- once nixd PR is merged and released, we'll need to pick it up in refactor-tractor: https://github.com/technowledgy/refactor-tractor/pull/15/commits/958fb93d770152a3775d34669147bb01d8f91c58
- nixf-diagnose is now enabled treewide. #438559 

@wolfgangwalther **apart** from nixd and refactor-tractor pieces, what else do we miss? E.g. do we still need a verifier for transformations not affecting calculated `meta` attributes? How are backports going to be handled?
