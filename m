From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Tue, 30 Sep 2025 13:59:04 +0000
Message-ID: <441728.c3352322221@nixpkgs.nixlore.dev>
In-Reply-To: <441728@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#issuecomment-3352322221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @hoh are you able to build `python3Packages.unsloth.tests.qlora-train-and-merge.gpuCheck`?
> 
> Thanks for providing the test command. The test most likely downloads a model from HuggingFace, which is not available from the sandbox environment.

Can we inject it using a FOD then?
