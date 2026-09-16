From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm-sdl-cpp: 0-unstable-2026-01-20 -> 2.0.0-pre1
Date: Wed, 16 Sep 2026 08:30:23 +0000
Message-ID: <530104.c5694482485@nixpkgs.nixlore.dev>
In-Reply-To: <530104@nixpkgs.nixlore.dev>
References: <530104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530104#issuecomment-5694482485
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR. While this is great work porting this project to their newer toolchain, upstream clearly states:

> [...] This release is not meant for production use, and should not be added to any package manager such as any Linux distribution, Homebrew or vcpkg.

[source](https://github.com/projectM-visualizer/frontend-sdl-cpp/releases#release-2.0.0-pre1)

--- 

I think it would be preferable to wait 'till this hits a stable release.
