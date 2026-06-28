From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add cuda_nvrtc to buildInputs for CUDA
Date: Sun, 28 Jun 2026 17:48:16 +0000
Message-ID: <536242.c4826901895@nixpkgs.nixlore.dev>
In-Reply-To: <536242@nixpkgs.nixlore.dev>
References: <536242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536242#issuecomment-4826901895
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed upstream's build of onnxruntime was directly linking against libnvrtc. I then found https://github.com/microsoft/onnxruntime/pull/28849 which just adds `CUDA::nvrtc` to the target_link_libraries. Working on testing a PR to bring this in now.
