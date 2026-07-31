From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use merged CUDA toolkit root
Date: Fri, 31 Jul 2026 15:32:07 +0000
Message-ID: <547689.c5144619842@nixpkgs.nixlore.dev>
In-Reply-To: <547689@nixpkgs.nixlore.dev>
References: <547689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547689#issuecomment-5144619842
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CMake's CUDA toolkit discovery expects a single toolkit root, 

It does not, `CUDAToolkit_ROOT` is a list. Also cf the recent hotfix concerning inclusion of nvcc/nativeBuildInputs in `CUDAToolkit_ROOT`
