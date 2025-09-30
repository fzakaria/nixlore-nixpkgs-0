From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Tue, 30 Sep 2025 06:40:29 +0000
Message-ID: <446976.c3350196800@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#issuecomment-3350196800
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I don't think so.  But I suspect that these inaccuracies will result into a stream of unexpected rebuilds on Hydra, widened now by the rocm dependencies.
