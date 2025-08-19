From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 19 Aug 2025 21:08:15 +0000
Message-ID: <433154.c3202228740@nixpkgs.nixlore.dev>
In-Reply-To: <433154@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#issuecomment-3202228740
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So when building my system, I saw nixos-init being compiled and included, and I assumed that it was also used for the rest of the initrd stuff, but that wasn't the case.

That's still an important test case. You tested that everything works fine even when not enabling nixos-init.

> This patch fixes it, by also bind mounting the store if it wasn't a mount point: https://github.com/r-vdp/nixpkgs/commit/846344515358df4afc61106b8feb5d59a959b090 https://github.com/r-vdp/nixpkgs/commit/55ffd4c589ae2e28597b0c6fec74347f50dbba60

Thank you! Implemented the fix now.
