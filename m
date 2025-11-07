From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cudaPackages.buildRedist: automatically remove runpath entries for stubs
Date: Fri, 07 Nov 2025 11:24:35 +0000
Message-ID: <459416.c3501989710@nixpkgs.nixlore.dev>
In-Reply-To: <459416@nixpkgs.nixlore.dev>
References: <459416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459416#issuecomment-3501989710
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will mean users don't have to set `LD_LIBRARY_PATH` before running e.g. vLLM like
```sh
LD_LIBRARY_PATH=/run/opengl-driver/lib vllm --version
```
Which has proven to be [quite the gotcha](https://github.com/NixOS/nixpkgs/issues/450190) for new users.
