From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghostty{,-bin}: 1.3.1 -> 1.4.0
Date: Tue, 27 Oct 2026 20:31:01 +0000
Message-ID: <579717.c6452835168@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6452835168
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh right our build script is like immensely badly designed with all the flags not doing what they're supposed to do... We can't really *disable* lib-vt compilation but we can just remove all of its outputs
