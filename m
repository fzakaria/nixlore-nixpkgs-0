From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 3.1.6.2 -> 3.1.7.0
Date: Mon, 03 Nov 2025 06:54:38 +0000
Message-ID: <457663.c3479145419@nixpkgs.nixlore.dev>
In-Reply-To: <457663@nixpkgs.nixlore.dev>
References: <457663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457663#issuecomment-3479145419
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gpupad was broken by CMake configuration, not related
- colmap, f3d were broken by their dependency `flann` for a while on aarch64-darwin
- embree, meshlab, openusd were broken by their dependency `ispc` for a while on aarch64-darwin
