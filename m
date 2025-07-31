From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Thu, 31 Jul 2025 17:25:42 +0000
Message-ID: <429882.r3076315475@nixpkgs.nixlore.dev>
In-Reply-To: <429882@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882#pullrequestreview-3076315475
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> _Please sanity check me on this - I find it hard to believe this is the first time we've needed to call remove-references-to on a path with spaces_

I find it easy to believe :) Lots of stuff in Nixpkgs assumes shell‐safe paths, sadly.

Thanks for fixing this! Please change the base branch to `staging`, since this will rebuild the world. `pkgs/build-support/nuke-references/nuke-refs.sh` has the same issue too, so if you don’t mind fixing it there that would be wonderful.
