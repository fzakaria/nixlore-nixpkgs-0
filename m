From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghostty{,-bin}: 1.3.1 -> 1.4.0
Date: Tue, 27 Oct 2026 18:03:39 +0000
Message-ID: <579717.c6449779805@nixpkgs.nixlore.dev>
In-Reply-To: <579717@nixpkgs.nixlore.dev>
References: <579717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579717#issuecomment-6449779805
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also FYI the desktop file should only use the raw executable name (there's a lint against this in Nixpkgs somewhere I'm pretty sure) so we need to add the installed path and then remove it again...
