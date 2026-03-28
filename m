From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-tvm-ffi: build torch-c-dlpack-ext C extension
Date: Sat, 28 Mar 2026 11:48:46 +0000
Message-ID: <504334.c4147934064@nixpkgs.nixlore.dev>
In-Reply-To: <504334@nixpkgs.nixlore.dev>
References: <504334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504334#issuecomment-4147934064
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally I thought we do need the dlpack ext for quack kernels (which also wants cutedsl), but now Im looking a bit deeper into the vllm code to understand whether/how they really use quack directly or just for some side-effect. So, switching to draft for now.

Ok, it seems like if/when we bump flash-attn in vllm to something a bit more recent this will become relevant. So I think exposing the dlpack makes sense, since tvm-ffi is already present and packaged anyways.
