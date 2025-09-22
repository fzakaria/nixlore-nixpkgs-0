From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.11 -> 0.0.12
Date: Mon, 22 Sep 2025 20:26:49 +0000
Message-ID: <444618.c3321376112@nixpkgs.nixlore.dev>
In-Reply-To: <444618@nixpkgs.nixlore.dev>
References: <444618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444618#issuecomment-3321376112
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since tested the package version directly through `bunx @qwen-code/qwen-code@0.0.12`, and that version does work correctly. Maybe related (maybe red herring) from upstream is some changes around loading tiktoken (https://github.com/QwenLM/qwen-code/pull/169).
