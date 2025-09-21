From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Sun, 21 Sep 2025 01:03:37 +0000
Message-ID: <429117.c3315410619@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3315410619
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poly2it probably this

```
(EngineCore_0 pid=966915)     Found GPU0 NVIDIA GeForce RTX 4090 which is of cuda capability 8.9.
(EngineCore_0 pid=966915)     Minimum and Maximum cuda capability supported by this version of PyTorch is
(EngineCore_0 pid=966915)     (12.0) - (12.0)
```

you probably compiled with `cudaCapabilities` set to [ 12 ] like chris did for the 5090
