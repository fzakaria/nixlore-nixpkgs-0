From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 23:20:15 +0000
Message-ID: <437306.c3226040293@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3226040293
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build failure here: https://hydra.nixos.org/build/305923232/nixlog/1.

The latest alpha release of pygls 2.0.0 supports 2025 (since https://github.com/openlawlibrary/pygls/pull/487), but then every other package that depends on pygls would have to be refactored to use 2.0.0a6.
