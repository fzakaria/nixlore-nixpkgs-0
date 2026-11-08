From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron{,-bin,-chromedriver}: 43 -> 45
Date: Sun, 08 Nov 2026 01:25:55 +0000
Message-ID: <582633.c6715600188@nixpkgs.nixlore.dev>
In-Reply-To: <582633@nixpkgs.nixlore.dev>
References: <582633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582633#issuecomment-6715600188
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain two of the packages failing to build.

- pvzge: I am going to mark it as broken: #584782.
- musicfree-desktop: I will fix it after this PR is merged; the fix is to update the lockfile patch, akin to what #563386 does.
