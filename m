From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Thu, 14 May 2026 04:41:37 +0000
Message-ID: <516017.c4447591260@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4447591260
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to note is that these changes break cross-compilation. I'm working on resolving that, at least for the curses build here: https://github.com/DaGenix/nixpkgs/tree/nethack-cross-compile. I'm relatively confident that these changes work for the curses build, but I'm still finishing up some testing.
