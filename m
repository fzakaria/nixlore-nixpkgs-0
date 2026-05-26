From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/security: warn if wrappers are disabled and wrappers are defined"
Date: Tue, 26 May 2026 14:50:18 +0000
Message-ID: <524467.c4545251084@nixpkgs.nixlore.dev>
In-Reply-To: <524467@nixpkgs.nixlore.dev>
References: <524467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524467#issuecomment-4545251084
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to self merge both this and the backport as this is unbreaking `security.enableWrappers` as designed, and strictly only removing warnings and assertions. Any other UX improvements should be made in a different PR.

The backport is probably more important.
