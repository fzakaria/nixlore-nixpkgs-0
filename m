From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Thu, 21 Aug 2025 08:31:32 +0000
Message-ID: <431450.c3209546418@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3209546418
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All changes in the `ci/` folder should be backported, so that we can easily backport all other changes, too, without hitting conflicts.

The "modules" folder addition in `ci/eval/default.nix` should not be a problem to backport, even without anything else.
