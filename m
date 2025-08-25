From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 25 Aug 2025 16:54:37 +0000
Message-ID: <427944.c3221013553@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3221013553
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using gfx9-generic for gfx906 is very bad from a performance standpoint

I have been building with targets `[ "gfx906" "gfx90a" ]` for my Radeon VII, to get around the CK failure when the only target is `gfx906`. Have you done a performance comparison between the targets?
