From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] buildRustPackage: warn on explicit useFetchCargoVendor
Date: Wed, 30 Jul 2025 20:40:01 +0000
Message-ID: <428640.c3137756968@nixpkgs.nixlore.dev>
In-Reply-To: <428640@nixpkgs.nixlore.dev>
References: <428640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428640#issuecomment-3137756968
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @niklaskorz @TomaSajt -- this doesn't make sense to backport unless we also backport the removals of the option. WDYT?

Yes that's the plan, but we're currently waiting on https://github.com/NixOS/nixpkgs/pull/423228 to reach release-25.05 before backporting the treewide.

Edit: backport of the treewide is happening in #432070
