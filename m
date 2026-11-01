From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.46 -> 1.47
Date: Sun, 01 Nov 2026 18:20:12 +0000
Message-ID: <581517.c6561978618@nixpkgs.nixlore.dev>
In-Reply-To: <581517@nixpkgs.nixlore.dev>
References: <581517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581517#issuecomment-6561978618
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am very confused rn. I get it to work when running it as `strace env ENABLE_VULKAN_RENDERDOC_CAPTURE=1 result/bin/qrenderdoc`. Without the `strace` I'm able to launch the game and make captures, but they don't show up in renderdoc.

https://github.com/user-attachments/assets/bf2f85ed-3b81-4623-9835-d4bb017fb6c8

I have the same issue in 1.44 and 1.47

(my testing setup is very jank btw, i had to backport a couple of bumps including this one to release-26.05 to test it properly on this machine)
