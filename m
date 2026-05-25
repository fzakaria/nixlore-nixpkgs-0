From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.24.4 -> 1.26.0
Date: Mon, 25 May 2026 20:47:07 +0000
Message-ID: <523244.rc3299896764@nixpkgs.nixlore.dev>
In-Reply-To: <523244.rc3299725509@nixpkgs.nixlore.dev>
References: <523244@nixpkgs.nixlore.dev> <523244.rc3299725509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523244#discussion_r3299896764
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix

Python support is disabled for cross compilation. I tried to enable it, but the dependency openblas faild to cross-compile. I think we should open another PR to support also cross compilation of the Python package.
