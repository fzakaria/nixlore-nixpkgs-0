From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord-rpc: fix build with CMake 4; various: disable discord-rpc
Date: Mon, 06 Oct 2025 19:11:58 +0000
Message-ID: <449212.c3373471808@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212#issuecomment-3373471808
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good to me for Parallel Launcher, though we could also just remove it from the derivation entirely. It appears PL doesn't use the nixpkgs version of the library at runtime at all. PL actually downloads its own precompiled version of the lib to /home/$USER/.local/share/parallel-launcher/plugins and `dlopen`s that one at runtime instead.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449212 --package parallel-launcher`
Commit: `297f8fb901ffc15d1a1f425b4875c50247dcc5c5`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parallel-launcher
