From: "anicolao" <anicolao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.11.3 -> 0.11.4
Date: Sun, 10 Aug 2025 01:38:35 +0000
Message-ID: <432177.c3172290054@nixpkgs.nixlore.dev>
In-Reply-To: <432177@nixpkgs.nixlore.dev>
References: <432177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432177#issuecomment-3172290054
X-GitHub-Login: anicolao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build for me on darwin, it errors out with
```
-[MTLComputePipelineDescriptorInternal setComputeFunction:withType:]:800: failed assertion `computeFunction must not be nil.'
```
