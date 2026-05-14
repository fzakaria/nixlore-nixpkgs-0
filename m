From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles-unwrapped: fix vulkan detection by adding vulkan-tools
Date: Thu, 14 May 2026 07:12:38 +0000
Message-ID: <518473.c4448524620@nixpkgs.nixlore.dev>
In-Reply-To: <518473@nixpkgs.nixlore.dev>
References: <518473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518473#issuecomment-4448524620
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bottles 63.1 introduced Vulkan support detection using vulkaninfo. This PR adds vulkan-tools to ensure Vulkan detection works correctly at runtime.

> Reference:
https://github.com/bottlesdevs/Bottles/blob/1000d50acece7048b1ef485fa94654ebaa9057ac/bottles/backend/utils/vulkan.py#L94

This is valuable info that I would love to see when I'm reading git log and wondering why bottles now needs vulkan-tools.
