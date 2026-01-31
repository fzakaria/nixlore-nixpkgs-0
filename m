From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Sat, 31 Jan 2026 10:22:31 +0000
Message-ID: <452275.c3828101060@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3828101060
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Worth flagging that `fetchFromGitea` is just a [shim over `fetchFromGithub`](https://github.com/NixOS/nixpkgs/blob/f92e02488663e3b290fde1640e53c9ccb010b00b/pkgs/build-support/fetchgitea/default.nix) so there's potential for some confusing error messages.

This should be resolved after #483216 is merged.
