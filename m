From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] Revert "nixos/security: warn if wrappers are disabled and wrappers are defined"
Date: Tue, 26 May 2026 15:04:33 +0000
Message-ID: <524472.r4364902088@nixpkgs.nixlore.dev>
In-Reply-To: <524472@nixpkgs.nixlore.dev>
References: <524472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524472#pullrequestreview-4364902088
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backwards compatible because this is strictly removing warnings and assertions. Fixes the intended use of `security.enableWrappers`.

Reviewed-by: dramforever <dramforever@users.noreply.github.com>
