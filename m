From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Sun, 20 Jul 2025 10:41:51 +0000
Message-ID: <426636.c3094433486@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3094433486
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: a bad commit is 6039e03bbdef29a5c4e51160f80eeb3f8ab52c14, a good commit is 02b587ef3bf7a2a64b321af5ff74747bd960c5b3

cc @DavHau 
Any idea why could https://github.com/NixOS/nixpkgs/pull/414448 cause a build failure with `nix build .#typespec` or `nix build .#renovate` on master? I only tested on `x86_64-linux`, and I can only reproduce it on my VM and @NyCodeGHG could reproduce it [on tmpfs](https://github.com/NixOS/nixpkgs/pull/426407#issuecomment-3090237552)

Edit: should be fixed by https://github.com/NixOS/nixpkgs/pull/423137, tracking for the staging-next PR: https://nixpk.gs/pr-tracker.html?pr=425387
