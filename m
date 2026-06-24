From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.16.6 -> 1.18.0
Date: Wed, 24 Jun 2026 22:11:12 +0000
Message-ID: <529532.c4794089373@nixpkgs.nixlore.dev>
In-Reply-To: <529532@nixpkgs.nixlore.dev>
References: <529532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529532#issuecomment-4794089373
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When backporting, can you make sure apps like org.gnome.Fractal and org.gnome.Evolution wont break? Their image loader uses flatpak-spawn to spawn its sandbox.

And at least for me this seems broken since I updated to flatpak 1.18.0.
More details: https://github.com/flatpak/flatpak/issues/6717
