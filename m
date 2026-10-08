From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: 4.39.27 -> 4.39.28
Date: Thu, 08 Oct 2026 15:57:19 +0000
Message-ID: <568805.c6063839634@nixpkgs.nixlore.dev>
In-Reply-To: <568805@nixpkgs.nixlore.dev>
References: <568805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568805#issuecomment-6063839634
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it does not build anymore while it did work yesterday... (at least for x86_64-linux, which I tested on my machine)

There were cases where the hash was different on darwin compared to the other platforms but never the hash suddently changed and a difference between x86_64 and aarch64
