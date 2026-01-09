From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc966DebianBinary: fix evaling pname
Date: Fri, 09 Jan 2026 08:30:14 +0000
Message-ID: <478128.c3727765155@nixpkgs.nixlore.dev>
In-Reply-To: <478128@nixpkgs.nixlore.dev>
References: <478128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478128#issuecomment-3727765155
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Inviting myself ig, since CI didn't want to request my review)

CI will never request a review for you, because changes to this derivation won't cause any rebuilds on the 4 platforms eval'd in CI. It does ping the haskell team members via codeowners. To receive maintainer pings, you should probably add a codeowner entry for this file for you instead.
