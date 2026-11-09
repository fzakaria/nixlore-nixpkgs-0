From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/freebsd: update x86_64-unknown-freebsd bootstrap-files
Date: Mon, 09 Nov 2026 17:15:10 +0000
Message-ID: <585491.c6746484547@nixpkgs.nixlore.dev>
In-Reply-To: <585491@nixpkgs.nixlore.dev>
References: <585491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585491#issuecomment-6746484547
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs up until it needs https://github.com/NixOS/nixpkgs/commit/e3e93a80b81f03e0ef4092a9b1b5051fdf970286. What that cherry picked, it runs up until `/nix/store/yhfawl4v5hp8z6vdrqm2gra78jlscn2p-python3.14-filelock-4.2.4.drv` which seems like it could very easily be a platform specific bug. Seems like a pretty definitive improvement over the prior state.

tagging @mweinelt to upload the new tarballs as we discussed on matrix :saluting_face: Script output is in the commit message.
