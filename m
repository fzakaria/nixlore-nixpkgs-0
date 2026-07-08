From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel{,-language-server}: stop setting default `STEEL_HOME`
Date: Wed, 08 Jul 2026 06:32:22 +0000
Message-ID: <539326.c4912008335@nixpkgs.nixlore.dev>
In-Reply-To: <539326@nixpkgs.nixlore.dev>
References: <539326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539326#issuecomment-4912008335
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package by default would be incomplete and require manual work to make it complete.

How so, shouldnt it fallback to the default `STEEL_HOME` path?

https://github.com/mattwparas/steel/blob/dec633b908afeafeaf62bab457a92e2bf873745a/crates/cargo-steel-lib/src/lib.rs#L16-L62
