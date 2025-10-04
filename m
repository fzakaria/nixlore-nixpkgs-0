From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: Fix build of vkcube
Date: Sat, 04 Oct 2025 21:54:22 +0000
Message-ID: <429720.c3368561595@nixpkgs.nixlore.dev>
In-Reply-To: <429720@nixpkgs.nixlore.dev>
References: <429720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429720#issuecomment-3368561595
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't this get fixed by <https://github.com/KhronosGroup/Vulkan-Tools/pull/1134>?

It has been merged, so I'm not sure what is the reason to pull it as a patch, since it is on master. Unstable could probably use the newest version of vulkan-tools [(which already has the commit)](https://github.com/KhronosGroup/Vulkan-Tools/commit/105d6c1fede00c3a9055e5a531ebf3d99bac406e), and Stable could then backport it with the patch.
