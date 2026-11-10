From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keyguard
Date: Tue, 10 Nov 2026 06:10:29 +0000
Message-ID: <568449.c6760437528@nixpkgs.nixlore.dev>
In-Reply-To: <568449@nixpkgs.nixlore.dev>
References: <568449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568449#issuecomment-6760437528
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ser I am no longer interested in being a maintainer for the package: https://github.com/NixOS/nixpkgs/pull/582600.

As far as I know there is nothing wrong with https://github.com/NixOS/nixpkgs/pull/495316, apart from the latest version targeting 3.2.0 (latest release seems to be 3.8.0). It introduces determinism to the build and make the gradle update fetch deps for both archs, which were common problems. Simply running the update script (`nix-shell maintainers/scripts/update.nix --argstr package keyguard`) on that branch might be enough but I can't promise because the upstream moves quickly.
