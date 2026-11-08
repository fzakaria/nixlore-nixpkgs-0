From: "Airradda" <Airradda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: 0.1.808-beta -> 0.1.916-beta, build from source
Date: Sun, 08 Nov 2026 11:36:38 +0000
Message-ID: <579264.c6720990812@nixpkgs.nixlore.dev>
In-Reply-To: <579264@nixpkgs.nixlore.dev>
References: <579264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579264#issuecomment-6720990812
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it built and from my testing it was working except for certain audio models. Unsloth added audio.cpp between these versions, and its Vulkan audio server failed to start on my AMD system because it couldn't find `libvulkan.so.1`. So, you'll want to add `vulkan-loader` to `targetPkgs`.
