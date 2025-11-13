From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: crash on startup when using gpu
Date: Thu, 13 Nov 2025 15:05:00 +0000
Message-ID: <459481.c3528228018@nixpkgs.nixlore.dev>
In-Reply-To: <459481@nixpkgs.nixlore.dev>
References: <459481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459481#issuecomment-3528228018
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated to 7.78.0 still have the same problem.

Can you kill all signal-desktop processes before you try again, and can you paste the relevant part of the output?

Also, can you try `nix run -- nixpkgs#signal-desktop --ozone-platform=wayland` as that works for me?

I'm also using sway.
