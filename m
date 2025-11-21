From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Fri, 21 Nov 2025 10:45:17 +0000
Message-ID: <458544.c3562464960@nixpkgs.nixlore.dev>
In-Reply-To: <458544@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#issuecomment-3562464960
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This https://github.com/facebook/pyrefly/pull/1651 fixes two failing tests _outside_ of a nix build (i.e. running `cargo test` in a dev env), but still can't quite figure out why its failing in the nix build
