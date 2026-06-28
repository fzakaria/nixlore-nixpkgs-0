From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add cuda_nvrtc to buildInputs for CUDA
Date: Sun, 28 Jun 2026 17:08:43 +0000
Message-ID: <536242.c4826803296@nixpkgs.nixlore.dev>
In-Reply-To: <536242@nixpkgs.nixlore.dev>
References: <536242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536242#issuecomment-4826803296
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not appear to fix the issue for me. While the reproducer from my issue on https://github.com/NixOS/nixpkgs/issues/536183 does pass on your branch, your branch is based off of a commit b48c387a1a1a4dc3e1a8c0e1999e241619754b67 from May 28, before the cudnn-frontend bump which caused the issue.

Also, https://github.com/NixOS/nixpkgs/pull/526689 added `cuda_nvrtc` to the `propagatedBuildInputs` of cudnn-frontend, so I wouldn't expect adding `cuda_nvrtc` to the `buildInputs` of `onnxruntime` to have any additional effect.
