From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.41.8 -> 2.2.3
Date: Tue, 21 Apr 2026 18:58:52 +0000
Message-ID: <512120.c4291064028@nixpkgs.nixlore.dev>
In-Reply-To: <512120@nixpkgs.nixlore.dev>
References: <512120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512120#issuecomment-4291064028
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that makes sense, except you could make `pkgs/by-name/mo/moon_1/package.nix` with `{ moon, fetchFromGitHub }: moon.overrideAttrs { ... }` and so on.

But yeah if upstream doesn't backport any bugfixes to 1.0 that wouldn't be responsible on our part...
