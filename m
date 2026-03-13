From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: enable ROCm/HIP execution provider
Date: Fri, 13 Mar 2026 11:08:45 +0000
Message-ID: <499005.c4054332660@nixpkgs.nixlore.dev>
In-Reply-To: <499005@nixpkgs.nixlore.dev>
References: <499005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499005#issuecomment-4054332660
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ** NOTE ** ROCm Execution Provider has been removed since 1.23 release. Please Migrate your applications to use the [MIGraphX Execution Provider](https://onnxruntime.ai/docs/execution-providers/MIGraphX-ExecutionProvider.html#migraphx-execution-provider)

https://onnxruntime.ai/docs/execution-providers/ROCm-ExecutionProvider.html

Removed in c3939fa2cff10cbeac9b5ccace8f3f43c340b4ea.
```
onnxruntime> CMake Error at onnxruntime_python.cmake:1028 (add_custom_command):
onnxruntime>   Error evaluating generator expression:
onnxruntime> 
onnxruntime>     $<TARGET_FILE:onnxruntime_providers_rocm>
onnxruntime> 
onnxruntime>   No target "onnxruntime_providers_rocm"
onnxruntime> Call Stack (most recent call first):
onnxruntime>   CMakeLists.txt:1688 (include)
```
Not sure, what you built on x86_64-linux, but certainly not onnxruntime wih `rocmSupport`.
