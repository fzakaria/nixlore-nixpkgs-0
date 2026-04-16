From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails with "no such user" errors when using nixos-init & userborn & mutable OverlayFS /etc
Date: Thu, 16 Apr 2026 22:07:39 +0000
Message-ID: <480020.c4263728752@nixpkgs.nixlore.dev>
In-Reply-To: <480020@nixpkgs.nixlore.dev>
References: <480020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480020#issuecomment-4263728752
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my experience, this happens while switching from immutable /etc to a mutable one. Once it occurs, all past generations also won't normally work (partially?); **the workaround is** to rebuild system again and perform a garbage collection, then rebuild it again. Since it doesn't happen often and there's a quick fix, it’s not a priority to fix.
