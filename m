From: "jakubrpawlowski" <jakubrpawlowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Mon, 22 Dec 2025 19:46:43 +0000
Message-ID: <473153.c3683922124@nixpkgs.nixlore.dev>
In-Reply-To: <473153@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#issuecomment-3683922124
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done! Updated to use CMake on all platforms for uniformity. 

Changes:
- Removed autotools (autoconf, automake) entirely
- CMake now used on both Linux and Darwin
- LuaJIT still used on Linux (lua5_1 on Darwin) as before
- Simplified code with less platform-specific logic

The fix still addresses the Darwin segfault issue while improving uniformity across platforms.
