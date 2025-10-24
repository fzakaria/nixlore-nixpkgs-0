From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binstall: 1.15.7 -> 1.15.9, fix CVE-2025-62518, add versionCheckHook
Date: Fri, 24 Oct 2025 18:11:25 +0000
Message-ID: <455310.c3444325215@nixpkgs.nixlore.dev>
In-Reply-To: <455310@nixpkgs.nixlore.dev>
References: <455310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455310#issuecomment-3444325215
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.15.8 does still use a vulnerable version of tokio-tar it seems

https://github.com/cargo-bins/cargo-binstall/blob/ae3bd540883cc0f031cc0468e20b833703d5445c/Cargo.lock#L4445

Edit: nvm, didn't see the patch
