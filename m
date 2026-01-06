From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: fix whisper-cpp FFmpeg format conversions
Date: Tue, 06 Jan 2026 21:51:01 +0000
Message-ID: <466621.c3716495757@nixpkgs.nixlore.dev>
In-Reply-To: <466621@nixpkgs.nixlore.dev>
References: <466621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466621#issuecomment-3716495757
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's all defined here https://gitlab.com/gaj-nixos/shared/-/tree/main/features/webApps/localLLM?ref_type=heads

With an example here https://gitlab.com/gaj-nixos/shared/-/blob/main/resources/test-config.nix?ref_type=heads#L237

I got a little carried await with this library which uses its own custom framework so feel free to ping me if you have any questions.

Great job finding out that upstream whisper-cpp will soon make this change obsolete ! I'll be glad to see it reverted once it isn't needed any more.
