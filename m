From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Fri, 15 Aug 2025 18:51:22 +0000
Message-ID: <434002.r3124831807@nixpkgs.nixlore.dev>
In-Reply-To: <434002@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#pullrequestreview-3124831807
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This [commit](https://github.com/NixOS/nixpkgs/pull/434002/commits/5aef7c5aeceea6874560f558c0576c871b861809) should come before the others, so that the attrs with your user is available to the `meta.maintainers` assignment. Otherwise, the CI will fail.
