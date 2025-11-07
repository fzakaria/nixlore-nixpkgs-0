From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: mark as broken haskellPackages last successful Hydra build from 2015 to 2024
Date: Fri, 07 Nov 2025 19:13:17 +0000
Message-ID: <459465.r3435859413@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465#pullrequestreview-3435859413
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a misus of `unsupported-platforms` which is intended to denote a package does not support a certain platform. That these builds have succeeded in the past suggests that this is not the case.

Conditional broken state can be achieved via `configuration-darwin.nix` if desired.
