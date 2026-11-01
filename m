From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.46 -> 1.47
Date: Sun, 01 Nov 2026 23:34:12 +0000
Message-ID: <581517.c6565560874@nixpkgs.nixlore.dev>
In-Reply-To: <581517@nixpkgs.nixlore.dev>
References: <581517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581517#issuecomment-6565560874
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False alarm on my part, the nix flake i was using for the project was extremely out of date running `nix flake update` fixed everything.

For the future do you know if it would be possible to create a test to just run something like `VK_LOADER_DEBUG=all ENABLE_VULKAN_RENDERDOC_CAPTURE=1 vkcube` with `programs.renderdoc.installVulkanLayer = true;` to ensure nothing got borked in between updates?
