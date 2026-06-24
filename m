From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: switch to LWJGL-CI/glfw
Date: Wed, 24 Jun 2026 12:05:46 +0000
Message-ID: <509002.c4789096659@nixpkgs.nixlore.dev>
In-Reply-To: <509002@nixpkgs.nixlore.dev>
References: <509002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509002#issuecomment-4789096659
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah sorry, i didn't read into the full context. This patchset is imo the way forward for glfw3-minecraft: https://github.com/jdkeke142/glfw-wayland-minecraft/

it allows for fallback to the old cursor warp behaviour, and works on newer and older minecraft versions at the same time.
