From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadow: enable upstream system tests
Date: Sat, 18 Jul 2026 06:13:17 +0000
Message-ID: <519044.c5010196945@nixpkgs.nixlore.dev>
In-Reply-To: <519044@nixpkgs.nixlore.dev>
References: <519044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519044#issuecomment-5010196945
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This blocks eval for nixos/unstable, as `nixosTests.shadow` is the channel-blocking set and now it disappeared.  (there's `nixosTests.shadow.login` and `nixosTests.shadow.system`)  This is defined in nixpkgs' `nixos/release-combined.nix`
