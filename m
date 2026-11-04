From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.3.5 -> 3.3.6
Date: Wed, 04 Nov 2026 22:53:20 +0000
Message-ID: <583282.c6644223556@nixpkgs.nixlore.dev>
In-Reply-To: <583282@nixpkgs.nixlore.dev>
References: <583282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583282#issuecomment-6644223556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Telemetry is off by default if you use CMake directly: https://github.com/microsoft/onnxruntime/blob/8c1f2936809a17054d793aeba309c6b0e5236a85/cmake/CMakeLists.txt#L173
If we used the Python script to build onnxruntime, it would be enabled by default: https://github.com/microsoft/onnxruntime/blob/8c1f2936809a17054d793aeba309c6b0e5236a85/tools/ci_build/build_args.py#L896
Anyway, I opened https://github.com/NixOS/nixpkgs/pull/583276.
