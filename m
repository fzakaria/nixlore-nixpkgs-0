From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.firecrawl-py: Build failure
Date: Wed, 27 Aug 2025 12:24:56 +0000
Message-ID: <437466.c3227993688@nixpkgs.nixlore.dev>
In-Reply-To: <437466@nixpkgs.nixlore.dev>
References: <437466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437466#issuecomment-3227993688
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce both on `x86_64-linux` and `aarch64-darwin` with `nix shell "github:NixOS/nixpkgs/nixos-unstable#python3Packages.firecrawl-py"`

FYI this should've been filed as a build failure issue for `python3Packages.firecrawl-py` as opposed to a bug in `open-webui`.
