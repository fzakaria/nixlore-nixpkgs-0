From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.39.0 -> 2.45.0
Date: Tue, 01 Sep 2026 17:09:33 +0000
Message-ID: <558431.c5497598375@nixpkgs.nixlore.dev>
In-Reply-To: <558431@nixpkgs.nixlore.dev>
References: <558431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558431#issuecomment-5497598375
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restacked to 2.41.0, released today, so this lands the latest version in one hop. Same single-file bump: version, src hash, npmDepsHash. The hashes come from ZenNotes' nix-update CI, which build-verified this exact derivation on a Nix runner (x86_64-linux) before the values were published to packaging/nix/release-data.json. 2.41.0 release notes: https://github.com/ZenNotes/zennotes/releases/tag/v2.41.0
