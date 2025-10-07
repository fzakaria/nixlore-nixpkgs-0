From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Tue, 07 Oct 2025 18:12:25 +0000
Message-ID: <449374.c3378030351@nixpkgs.nixlore.dev>
In-Reply-To: <449374@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#issuecomment-3378030351
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A `nix run .#playball` didn't reveal any issues.

yeah, all my suggestions were zero-rebuild

also a general tip: build packages from a local Nixpkgs clone with flakeless `nix-build -A PACKAGE`, which doesn't waste time (and your drive's longevity) to copy the entire Git tree of Nixpkgs into the store
