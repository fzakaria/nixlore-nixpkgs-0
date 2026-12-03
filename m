From: "palontologist" <palontologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix-native linux-tkg patch/preset integration for gaming/performance kernels
Date: Thu, 03 Dec 2026 05:07:27 +0000
Message-ID: <596912.c7368399178@nixpkgs.nixlore.dev>
In-Reply-To: <596912@nixpkgs.nixlore.dev>
References: <596912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596912#issuecomment-7368399178
X-GitHub-Login: palontologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up: the draft nixpkgs-style variant now has real pinned values (linux 6.18.2 source hash, linux-tkg rev `0232433f9cdb7aa757fc238a83acd14377e4ff30`, linux-tkg fetch hash), and the Nix files parse-check. Draft files: https://github.com/palontologist/nix-tkg/tree/main/nixpkgs\n\nStill pending before a real PR: add a committed maintainer (I’m not currently in `maintainers/maintainer-list.nix`), run an actual `x86_64-linux` kernel build, and confirm preferred scope with maintainers.
