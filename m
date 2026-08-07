From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Fri, 07 Aug 2026 13:19:50 +0000
Message-ID: <526691.c5217578564@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#issuecomment-5217578564
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgsCuda.python313Packages.flashinfer` fails with

```
Checking runtime dependencies for flashinfer_python-0.6.16.post1-py3-none-any.whl
  - cuda-python not installed
  - nccl4py not installed
```

updating to 0.6.16-post2 unsurprisingly is the same
