From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfetch: init at 0.1.0-unstable-2026-06-3
Date: Wed, 01 Jul 2026 23:45:15 +0000
Message-ID: <537145.c4860928891@nixpkgs.nixlore.dev>
In-Reply-To: <537145@nixpkgs.nixlore.dev>
References: <537145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537145#issuecomment-4860928891
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I don't understand; when I use `nix run .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.libfetch` I get a working aarch64 executable, but when I run `nixpkgs-review` the build on aarch64 fails with an empty log.

EDIT: never mind, it needs to be specified explicitly that it's a cross build.
