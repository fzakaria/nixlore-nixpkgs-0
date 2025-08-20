From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gcc
Date: Wed, 20 Aug 2025 00:31:21 +0000
Message-ID: <435070.c3203467626@nixpkgs.nixlore.dev>
In-Reply-To: <435070@nixpkgs.nixlore.dev>
References: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070#issuecomment-3203467626
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t see any particular reason to disable it on non‐Darwin unless it bloats the closure significantly. It’s a pretty bad Objective‐C compiler regardless of platform, though, so I’d recommend using Clang even on Linux.
