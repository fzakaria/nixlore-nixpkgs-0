From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.0.0 -> 1.1.0
Date: Thu, 26 Nov 2026 19:26:35 +0000
Message-ID: <593663.r6079518065@nixpkgs.nixlore.dev>
In-Reply-To: <593663@nixpkgs.nixlore.dev>
References: <593663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593663#pullrequestreview-6079518065
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Failed build `pkgsCuda.llama-cpp` with:
```
/build/source/ggml/src/ggml-cuda/ggml-cuda.cu:102:10: fatal error: nvml.h: No such file or directory
  102 | #include <nvml.h>
      |          ^~~~~~~~
