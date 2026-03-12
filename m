From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Fix Windows pthread handling
Date: Thu, 12 Mar 2026 10:06:32 +0000
Message-ID: <457066.c4045473408@nixpkgs.nixlore.dev>
In-Reply-To: <457066@nixpkgs.nixlore.dev>
References: <457066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457066#issuecomment-4045473408
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are applications going to expect this commonly enough we should just include it in stdenv, for consistency with unix platforms?

If not, we now have a [good mechanism for custom Rust target specs](https://github.com/NixOS/nixpkgs/pull/446668).  Perhaps that's helpful.
