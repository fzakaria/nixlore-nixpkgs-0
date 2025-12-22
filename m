From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.saxpy: passthru.gpuCheck -> passthru.tests.runOnGpu.gpuCheck
Date: Mon, 22 Dec 2025 16:24:57 +0000
Message-ID: <472663.c3682805965@nixpkgs.nixlore.dev>
In-Reply-To: <472663@nixpkgs.nixlore.dev>
References: <472663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472663#issuecomment-3682805965
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to object: having an identical copy of `saxpy` under `tests` is not really meaningful, it doesn't test anything. In my impl I was scanning for `gpuCheck`s both under leaves and under leaves' `tests.*`
