From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.32.0
Date: Wed, 29 Jul 2026 23:08:29 +0000
Message-ID: <547208.r4813656041@nixpkgs.nixlore.dev>
In-Reply-To: <547208@nixpkgs.nixlore.dev>
References: <547208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547208#pullrequestreview-4813656041
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260729230829.XogKqhICiJcEL3IkF3Fx7qFW7rMcTOY77404OvarVAc@z>

`deps.txt` changes match. cmake changes reviewed.

> cuDNN and cuFFT are now optional at runtime for the CUDA EP, and nvrtc is no longer linked, which significantly reduces the required CUDA redistributable footprint

May need some attention.
