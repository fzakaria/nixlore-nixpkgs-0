From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envypn-font: use installFonts
Date: Mon, 11 May 2026 01:32:22 +0000
Message-ID: <513541.c4416946198@nixpkgs.nixlore.dev>
In-Reply-To: <513541@nixpkgs.nixlore.dev>
References: <513541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513541#issuecomment-4416946198
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we don't move the hook I guess the other (kind of silly way) to do it would be put the `mkfontdir` in preFixup, I guess
