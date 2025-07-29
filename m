From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Tue, 29 Jul 2025 21:27:52 +0000
Message-ID: <429117.c3134131582@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3134131582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got some error testing `./result/bin/vllm serve Qwen/Qwen2.5-1.5B-Instruct`:
> 
> ```
>   File "/nix/store/w6y1y8b1l31gjkncdbl5g9d5pzbjkc57-python3.12-vllm-0.10.0/lib/python3.12/site-packages/vllm/v1/attention/backends/cpu_attn.py", line 587, in forward
>     import intel_extension_for_pytorch.llm.modules as ipex_modules
> ModuleNotFoundError: No module named 'intel_extension_for_pytorch'
> INFO:     127.0.0.1:51088 - "POST /v1/completions HTTP/1.1" 500 Internal Server Error
> ```

On which platform?
