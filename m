From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: fix dynamic loading for IGC
Date: Sun, 25 Oct 2026 00:49:45 +0000
Message-ID: <576944.rc4369137516@nixpkgs.nixlore.dev>
In-Reply-To: <576944.patch.286581d1874c@nixpkgs.nixlore.dev>
References: <576944@nixpkgs.nixlore.dev> <576944.patch.286581d1874c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576944#discussion_r4369137516
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix b/pkgs/by-name/in/intel-compute-runtime-legacy1/package.nix

Not a maintainer. IMO, add $drivers/lib/libze_intel_gpu.so.1 to the existing patchelf --set-rpath for consistency.
