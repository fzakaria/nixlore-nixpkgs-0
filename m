From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.12.0 -> 4.13.0
Date: Mon, 12 Jan 2026 04:45:45 +0000
Message-ID: <479136.c3736866332@nixpkgs.nixlore.dev>
In-Reply-To: <479136@nixpkgs.nixlore.dev>
References: <479136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479136#issuecomment-3736866332
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds with CUDA. I was also able to run the GPU tests with

```console
NIXPKGS_CONFIG=/home/connorbaker/.config/nixpkgs/config-sm89.nix nix build --impure -L github:NixOS/nixpkgs/pull/479136/merge#opencv.passthru.tests.opencv4-tests
```
