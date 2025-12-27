From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] apple-sdk: drop `FamilyDisplayName`
Date: Sat, 27 Dec 2025 08:02:54 +0000
Message-ID: <472778.c3693816449@nixpkgs.nixlore.dev>
In-Reply-To: <472778@nixpkgs.nixlore.dev>
References: <472778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472778#issuecomment-3693816449
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `gnugrep` build/tests on aarch64-darwin, according to bisect, (thus blocking stdenv):
https://hydra.nixos.org/build/317099524/nixlog/84/tail
