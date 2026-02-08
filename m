From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: fails on git deps containing Cargo.toml files requiring nightly
Date: Sun, 08 Feb 2026 06:05:08 +0000
Message-ID: <488218.c3866250624@nixpkgs.nixlore.dev>
In-Reply-To: <488218@nixpkgs.nixlore.dev>
References: <488218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488218#issuecomment-3866250624
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a recently opened PR, that solves the issue with the cargo metadata command erroring out:
https://github.com/NixOS/nixpkgs/pull/486983
