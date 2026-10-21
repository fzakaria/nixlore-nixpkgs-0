From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix `overrideAttrs` behavior for `cargoHash`
Date: Wed, 21 Oct 2026 22:22:05 +0000
Message-ID: <514218.c6327842526@nixpkgs.nixlore.dev>
In-Reply-To: <514218@nixpkgs.nixlore.dev>
References: <514218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514218#issuecomment-6327842526
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closing in favor of https://github.com/NixOS/nixpkgs/pull/472287. that solution also fixes the tree-sitter example above, and reading through the discussion there, it's more technically correct than the approach here.
