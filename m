From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Tue, 04 Nov 2025 23:19:46 +0000
Message-ID: <457803.r3418930303@nixpkgs.nixlore.dev>
In-Reply-To: <457803@nixpkgs.nixlore.dev>
References: <457803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803#pullrequestreview-3418930303
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The direct reference in onnxruntime reappers when `cudaCapabilities` is extended from `"8.6" "8.9"` to the full default: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3488314028

So I'm in faovur of merging as is

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
