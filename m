From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.pypdfium2: skip test that does not work on ZFS
Date: Sun, 23 Aug 2026 20:20:05 +0000
Message-ID: <555821.c5388255567@nixpkgs.nixlore.dev>
In-Reply-To: <555821@nixpkgs.nixlore.dev>
References: <555821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555821#issuecomment-5388255567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we usually skip such tests everywhere as they are very specific to the underlying machine and may not work on other file systems on darwin and it is annoying if they fail in CI here but not local or something else.
