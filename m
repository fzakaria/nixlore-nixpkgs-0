From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Mon, 02 Feb 2026 13:45:56 +0000
Message-ID: <485978.c3835216713@nixpkgs.nixlore.dev>
In-Reply-To: <485978@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#issuecomment-3835216713
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just did some testing on a CUDA-capable machine and the GPU support seems to be working (at least `nvidia-smi` showed the corresponding process).

Noted the following behavior however: Upon start of `llmster`, a `.lmstudio` directory gets created in `$HOME` which also contains the `lms` binary. I thus updated the derivation to only contain the actual `llmster` binary with its required bundle files.
