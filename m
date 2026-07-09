From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: workaround the embedded bun - fixes #516857
Date: Thu, 09 Jul 2026 15:14:54 +0000
Message-ID: <532447.rc3552734933@nixpkgs.nixlore.dev>
In-Reply-To: <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
References: <532447@nixpkgs.nixlore.dev> <532447.patch.a38a26b43e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532447#discussion_r3552734933
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiro-cli/package.nix b/pkgs/by-name/ki/kiro-cli/package.nix

Why not pull from https://prod.download.cli.kiro.dev/stable/2.12.0/kirocli-x86_64-linux.tar.xz or something? That's what the official installer script pulls from...
