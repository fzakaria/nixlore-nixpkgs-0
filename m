From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: fix dir name collision
Date: Tue, 30 Sep 2025 08:31:33 +0000
Message-ID: <447298.c3350667286@nixpkgs.nixlore.dev>
In-Reply-To: <447298@nixpkgs.nixlore.dev>
References: <447298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447298#issuecomment-3350667286
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official cargo vendor implementation does not work, yes.

Btw, if you want to build the package, you can just patch the lockfile (remove one of the duplicate entries)
(Note: you'll need to use cargoPatches instead of patches)
