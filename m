From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Thu, 19 Mar 2026 23:14:45 +0000
Message-ID: <498040.c4094014230@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4094014230
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently trying to build this for cuda and there are definitely some things missing: https://github.com/vllm-project/vllm/blame/releases/v0.17.0/requirements/cuda.txt

Like nvidia-cutlass-dsl and quack-kernels. If I get this to run, I'll report back.
