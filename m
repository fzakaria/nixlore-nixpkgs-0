From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: allow to override ROCM GPU targets
Date: Wed, 20 Aug 2025 15:54:02 +0000
Message-ID: <435263.c3206970505@nixpkgs.nixlore.dev>
In-Reply-To: <435263@nixpkgs.nixlore.dev>
References: <435263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435263#issuecomment-3206970505
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be better to have a single `gpuTargets` arg that works for CUDA or HIP depending on what's enabled? That's how some other packages like torch do this.

Otherwise seems fine.
