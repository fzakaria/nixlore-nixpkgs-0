From: "SakulK" <SakulK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: fix build
Date: Fri, 07 Nov 2025 16:44:41 +0000
Message-ID: <457500.c3503601789@nixpkgs.nixlore.dev>
In-Reply-To: <457500@nixpkgs.nixlore.dev>
References: <457500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457500#issuecomment-3503601789
X-GitHub-Login: SakulK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can someone also confirm if this is failing to build on stable and needs a backport?

`nix run github:nixos/nixpkgs/nixos-25.05#boxflat` works fine, PyYAML version on stable is still `6.0.2`
