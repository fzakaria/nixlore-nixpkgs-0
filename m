From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] importNpmLock: fix handling of git url
Date: Wed, 29 Oct 2025 14:55:56 +0000
Message-ID: <456663.c3462035671@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663#issuecomment-3462035671
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a test please? See `pkgs/build-support/rust/test/import-cargo-lock/default.nix` for an example from the Rust ecosystem. It's wired into the test system here:

https://github.com/NixOS/nixpkgs/blob/061c55856b29b8b9360e14231a0986c7f85f1130/pkgs/test/default.nix#L166
