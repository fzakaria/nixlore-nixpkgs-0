From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: revert accursed curl patch from nix too
Date: Wed, 01 Jul 2026 01:27:47 +0000
Message-ID: <537234.c4849411690@nixpkgs.nixlore.dev>
In-Reply-To: <537234@nixpkgs.nixlore.dev>
References: <537234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537234#issuecomment-4849411690
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should probably target `staging-next` where we’ve bumped to a curl version that has the patch included (and therefore the Lix derivation is reverting it), so it’ll need adjusting to match.
