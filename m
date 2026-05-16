From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Sat, 16 May 2026 22:53:53 +0000
Message-ID: <518204.r4304468743@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#pullrequestreview-4304468743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
 ➜ ./result/bin/llama --help
load_backend: loaded BLAS backend from /nix/store/wfndqvgbvd3ws4v0rnaqp7i84k710xvk-llama-cpp-8983/bin/libggml-blas.so
load_backend: loaded CPU backend from /nix/store/wfndqvgbvd3ws4v0rnaqp7i84k710xvk-llama-cpp-8983/bin/libggml-cpu-haswell.so
----- common params -----
```

That's the best it can do on my hardware

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
