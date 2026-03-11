From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda_nvcc: fix host_defines.h `__noinline__` conflict under clang
Date: Wed, 11 Mar 2026 00:35:40 +0000
Message-ID: <498681.c4035382620@nixpkgs.nixlore.dev>
In-Reply-To: <498681@nixpkgs.nixlore.dev>
References: <498681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498681#issuecomment-4035382620
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/cuda-maintainers I found this patch helpful when working with clang-as-CUDA-compiler, but I have since given up on the clang approach for other reasons. Thought I would open a draft PR in case it was of interest to anyone else.
