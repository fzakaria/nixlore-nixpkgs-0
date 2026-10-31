From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven.buildMavenPackage: enable strictDeps and __structuredAttrs by default
Date: Sat, 31 Oct 2026 23:43:52 +0000
Message-ID: <581565.c6550723397@nixpkgs.nixlore.dev>
In-Reply-To: <581565@nixpkgs.nixlore.dev>
References: <581565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581565#issuecomment-6550723397
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting another builder migrated to `strictDeps` by default is great - but please consider also enabling [`__structuredAttrs` by default](https://github.com/NixOS/nixpkgs/issues/205690) (the [Rust](https://github.com/NixOS/nixpkgs/pull/575297) and [Go](https://github.com/NixOS/nixpkgs/pull/580477) builders are also moving towards that).
