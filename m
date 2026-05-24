From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] darwin.sourceRelease: 26.3 -> 26.4
Date: Sun, 24 May 2026 18:49:37 +0000
Message-ID: <518245.c4529659158@nixpkgs.nixlore.dev>
In-Reply-To: <518245@nixpkgs.nixlore.dev>
References: <518245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518245#issuecomment-4529659158
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let’s hold off on backports until we see if Apple has broken the world in a point release again.

The two biggest changes I’ve seen were updating the system libc++ to libc++ 21 and dropping ARM64 from the stubs (which is why I expect the 27.4 SDK to drop x86_64 from the stubs …).
