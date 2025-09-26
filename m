From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onetbb: build tbbbind
Date: Fri, 26 Sep 2025 16:01:59 +0000
Message-ID: <446169.c3339356993@nixpkgs.nixlore.dev>
In-Reply-To: <446169@nixpkgs.nixlore.dev>
References: <446169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446169#issuecomment-3339356993
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the closure size difference?

➜ nix store diff-closures github:nixos/nixpkgs/60963dd28f9b58691d347604cccd3c1aec8ad831#onetbb .#onetbb
hwloc: ∅ → 2.12.2, +441.7 KiB
