From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prrte,pmix: 3.0.13 -> 4.1.0, 5.0.10 -> 6.1.0
Date: Mon, 06 Apr 2026 17:19:07 +0000
Message-ID: <506779.c4193798379@nixpkgs.nixlore.dev>
In-Reply-To: <506779@nixpkgs.nixlore.dev>
References: <506779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506779#issuecomment-4193798379
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason, the openmpi change from https://github.com/NixOS/nixpkgs/pull/411370 to make it find pmix with pkg-config fails the darwin build, so I opened a PR that documents this in a Nix comment:

- https://github.com/NixOS/nixpkgs/pull/507323

Should be 0 rebuilds, and trivial to merge.
