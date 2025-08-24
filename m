From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Sun, 24 Aug 2025 13:12:52 +0000
Message-ID: <429117.c3218097129@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3218097129
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix `python3Packages.flashinfer` in 163f965 but the build still fails with

```
> Checking runtime dependencies for flashinfer_python-0.2.14-py3-none-any.whl
>   - cuda-python not installed
>   - nvidia-cudnn-frontend not installed 
```

It seems these are completely missing from Nixpkgs
