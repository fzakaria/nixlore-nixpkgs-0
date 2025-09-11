From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vintagestory_1.21.1_=E2=86=92_1.21.1-rc.2?=
Date: Thu, 11 Sep 2025 07:37:53 +0000
Message-ID: <441964.c3278913036@nixpkgs.nixlore.dev>
In-Reply-To: <441964@nixpkgs.nixlore.dev>
References: <441964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441964#issuecomment-3278913036
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, but I'm sorry, that's not how nixpkgs works. We only carry stable releases of packages (with some exceptions but this isn't that). We can't keep a package in just the unstable repo, because when the next release hits, everything that is unstable becomes stable.

I loosely maintain a vintagestory-beta package at https://github.com/dtomvan/vs2nix, you can install that with `nix profile install github:dtomvan/vs2nix#vintagestory-beta`. Occasionally I lag behind though. And sometimes there isn't an RC, so you get the same as with the stable vintagestory package.

Hope that helps.
