From: "legacynode" <legacynode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: align package with upstream Nix definition
Date: Fri, 06 Nov 2026 21:43:53 +0000
Message-ID: <575852.c6696497614@nixpkgs.nixlore.dev>
In-Reply-To: <575852@nixpkgs.nixlore.dev>
References: <575852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575852#issuecomment-6696497614
X-GitHub-Login: legacynode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I restored the original `platforms` declaration and updated cliamp to 2.4.0. The package now uses `buildGoLatestModule`, matching upstream and satisfying the release’s Go version requirement.

The x86_64-linux build, Go tests and install check passed locally. I also verified the version output, wrapper, desktop file and icon. `nixpkgs-review` did not complete because fetching nixpkgs stalled.
