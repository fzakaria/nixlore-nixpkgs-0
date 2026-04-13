From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.21-unstable-2026-02-11 -> 1.0.22-unstable-2026-04-09
Date: Mon, 13 Apr 2026 07:21:17 +0000
Message-ID: <509381.c4234541496@nixpkgs.nixlore.dev>
In-Reply-To: <509381@nixpkgs.nixlore.dev>
References: <509381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509381#issuecomment-4234541496
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to the way the project handles backports of security issues, they do not always publish a release directly but fixes are put directly on the `stable` branch.

See https://github.com/NixOS/nixpkgs/pull/464379
