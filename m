From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] desktopToDarwinBundle: add fallback icon
Date: Sun, 28 Jun 2026 01:45:28 +0000
Message-ID: <536162.c4823955853@nixpkgs.nixlore.dev>
In-Reply-To: <536162@nixpkgs.nixlore.dev>
References: <536162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536162#issuecomment-4823955853
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that the OS was just refusing to display the icons because I was trying to launch an app directly out of the nix store (instead of making a copy in `/Applications` or `~/Applications`). I tested it properly with Thorium and it worked perfectly.
