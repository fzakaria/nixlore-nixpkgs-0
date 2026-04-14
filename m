From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 14 Apr 2026 15:56:42 +0000
Message-ID: <464258.c4245327206@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-4245327206
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nix.dev/manual/nix/2.34/language/advanced-attributes#adv-attr-structuredAttrs
and https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-strictDeps

Basically you add `__structuredAttrs = true;` and `strictDeps = true;` to the derivation, and check if it still builds, if not, you fix any errors that came up.
