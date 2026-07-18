From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.albumentations: Does not build (with CUDA support)
Date: Sat, 18 Jul 2026 20:16:37 +0000
Message-ID: <543263.c5012770264@nixpkgs.nixlore.dev>
In-Reply-To: <543263@nixpkgs.nixlore.dev>
References: <543263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543263#issuecomment-5012770264
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is resolved by #541212, I even built it with `cudaSupport = true` just to make sure. It's actually not specific to CUDA at all, it's caused by Pillow (you can see this in the fix: https://github.com/NixOS/nixpkgs/pull/541212/changes/e6b482cc0bb9f7a72538f154b5572885a8146ede). Needs a backport to stable once it's merged.
