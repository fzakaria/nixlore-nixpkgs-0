From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-pgrx: expose generic helper as separate file & use versionCheckHook
Date: Sat, 30 May 2026 19:31:24 +0000
Message-ID: <526051.c4584141245@nixpkgs.nixlore.dev>
In-Reply-To: <526051@nixpkgs.nixlore.dev>
References: <526051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526051#issuecomment-4584141245
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this allow you to do, that you can't do with `cargo-pgrx.overrideAttrs`?

Not have to also call `fetchCrate` and `fetchCargoVendor` (because `overrideAttrs` doesnt support setting `cargoHash`) again and probably other stuff, this is makes it easier for me to maintain many more cargo-pgrx versions not in nixpkgs and there is no downside to this change afaik.
