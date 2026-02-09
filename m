From: "sinrohit-desco" <sinrohit-desco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: fix build on systems with older glibc
Date: Mon, 09 Feb 2026 12:50:24 +0000
Message-ID: <487673.c3871525327@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673#issuecomment-3871525327
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be done for the other -binary.nix files in the same folder

The other (ghc/902-binary) builds fine with older glibc, so not sure if I should make the same change here too.

> Also this needs to target the right branch

Could you please help me change the base branch to `staging` of this PR ? I can't see the `edit` option anymore, maybe I lack permissions. @wolfgangwalther
