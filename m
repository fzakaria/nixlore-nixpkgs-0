From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: Split into multiple packages
Date: Wed, 22 Oct 2025 14:37:00 +0000
Message-ID: <454240.r3365435653@nixpkgs.nixlore.dev>
In-Reply-To: <454240@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240#pullrequestreview-3365435653
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We also need a `throw` alias for `iroh` since it no longer exists as an attribute.

To avoid CI failures, please ensure to run `nix-shell --run treefmt` after making the changes.
