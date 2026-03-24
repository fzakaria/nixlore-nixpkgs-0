From: "Sharparam" <Sharparam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filen-cli: 0.0.34 -> 0.0.36
Date: Tue, 24 Mar 2026 13:57:48 +0000
Message-ID: <501828.c4118530645@nixpkgs.nixlore.dev>
In-Reply-To: <501828@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828#issuecomment-4118530645
X-GitHub-Login: Sharparam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the current version of `filen-cli` in nixpkgs (v0.0.34) actually fails to build on macOS (darwin) due to some gyp error, so this PR would additionally fix that build failure.

The error I get matches that from the latest `aarch64-darwin` build in Hydra: https://hydra.nixos.org/build/324781319#tabs-summary
