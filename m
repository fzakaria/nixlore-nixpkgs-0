From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Sun, 14 Sep 2025 21:06:12 +0000
Message-ID: <429117.c3289898717@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3289898717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the suggestion @stapelberg! Now that #441776 was merged, can you test once more?
> 
> Sure! It took a little while 😅 (4:09:46,29 total)
> 
> Indeed, now the build completes even without any overlays and/or patches.
> 
> I ran vllm and it seems to work:
> 
> ```
> % LD_LIBRARY_PATH=/run/opengl-driver/lib vllm serve "swiss-ai/Apertus-8B-2509"
> INFO 09-14 19:23:14 [__init__.py:241] Automatically detected platform cuda.                                   
> (APIServer pid=3514) INFO 09-14 19:23:15 [api_server.py:1805] vLLM API server version 0.10.1.1
> (APIServer pid=3514) INFO 09-14 19:23:15 [utils.py:326] non-default args: {'model_tag': 'swiss-ai/Apertus-8B-2509', 'model': 'swiss-ai/Apertus-8B-2509'}
> (APIServer pid=3514) INFO 09-14 19:23:20 [__init__.py:711] Resolved architecture: TransformersForCausalLM
> […]
> ```
> 
> Thanks

Yes, this is a heavy to build package... Glad that it works for you!
