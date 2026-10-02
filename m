From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: 0-unstable-2026-07-18 -> 0-unstable-2026-10-02
Date: Fri, 02 Oct 2026 01:31:33 +0000
Message-ID: <569225.c5943910442@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225#issuecomment-5943910442
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably effort for another PR, but pegasus should updated with `strictDeps`, `__structuredAttrs`, and probably `nix-update-script` so the bot can automatically open PRs every so often. Looks like there's not a ton of activity upstream so it shouldn't be too inundating. `versionCheckHook`/doInstallCheck as well if there's a flag that prints the version.
