From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.4 -> 3.8.6
Date: Sat, 21 Mar 2026 13:37:19 +0000
Message-ID: <477164.c4103357324@nixpkgs.nixlore.dev>
In-Reply-To: <477164@nixpkgs.nixlore.dev>
References: <477164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477164#issuecomment-4103357324
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I was actually able to build most of `libarchive.passthru.tests` (x86_64-linux, commit 76609c3cd6721dec2f458741389a79d0bb3d00aa) last night when I left it running. The only failure I encountered was `local-overlay-store - nix-functional-tests:stale-file-handle` in `nix-functional-tests-2.31.3` (and thus `nix-2.31.3`). I don't think it's a relevant failure, since some folks are reporting the same on master (https://github.com/NixOS/nixpkgs/issues/496466). Everything else built successfully.

Logs anyway: [nix-functional-tests.txt](https://github.com/user-attachments/files/26158791/nix-functional-tests.txt)
