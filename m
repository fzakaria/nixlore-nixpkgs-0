From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: switch to LWJGL-CI/glfw
Date: Fri, 02 Oct 2026 08:31:46 +0000
Message-ID: <509002.c5948253104@nixpkgs.nixlore.dev>
In-Reply-To: <509002@nixpkgs.nixlore.dev>
References: <509002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509002#issuecomment-5948253104
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I would prefer `fetchpatch`-ing the patches from [jdkeke142/glfw-wayland-minecraft](https://github.com/jdkeke142/glfw-wayland-minecraft/?rgh-link-date=2026-10-01T21%3A03%3A26Z) over pulling them into nixpkgs.

Actually, I submitted this PR before that repo existed, but I'm okay with switching to that one.

I'll take another look at it later, since things may have changed by now. For example, Minecraft 26.3 has already switched to SDL.
