From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add ROCm support
Date: Wed, 22 Oct 2025 03:15:14 +0000
Message-ID: <454399.rc2450301529@nixpkgs.nixlore.dev>
In-Reply-To: <454399@nixpkgs.nixlore.dev>
References: <454399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454399#discussion_r2450301529
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix

- Should we set `cudaSupport = false`?
- Should there be a top level alias for onnxruntime without accel, similar to `triton-no-cuda`? I'm not sure what best practice is.
