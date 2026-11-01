From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.46 -> 1.47
Date: Sun, 01 Nov 2026 15:14:25 +0000
Message-ID: <581517.c6559818566@nixpkgs.nixlore.dev>
In-Reply-To: <581517@nixpkgs.nixlore.dev>
References: <581517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581517#issuecomment-6559818566
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is a me issue but installing the vulkan layer and then running a test vulkan program with `ENABLE_VULKAN_RENDERDOC_CAPTURE=1` no longer works?

Looking at `/home/user/.local/share/vulkan/implicit_layer.d/renderdoc_capture.json` after installing everything looks fine, so this seems like an upstream issue?
