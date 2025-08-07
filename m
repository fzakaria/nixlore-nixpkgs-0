From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.12.1 -> 1.13.0
Date: Thu, 07 Aug 2025 08:02:56 +0000
Message-ID: <431677.r3095911875@nixpkgs.nixlore.dev>
In-Reply-To: <431677@nixpkgs.nixlore.dev>
References: <431677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431677#pullrequestreview-3095911875
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good, I tested basic functionality on x86_64-linux.

In the future this could be interesting:

> Meson build system was added alongside the existing Makefile.
While support for make will be kept for future releases, we might eventually
transitioning fully to the new system.
Meson support is still considered experimental and may still have issues.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
