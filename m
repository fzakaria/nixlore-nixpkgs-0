From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Mon, 25 May 2026 19:38:00 +0000
Message-ID: <473267.c4536752463@nixpkgs.nixlore.dev>
In-Reply-To: <473267@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#issuecomment-4536752463
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation for multiarch builds is [here](https://github.com/Red-M/dotfiles/blob/7b9ad0693f3f26c3e48337aa744e67b7c79e3662/NixOS/pkgs/monado/multiarch.nix) [the usage](https://github.com/Red-M/dotfiles/blob/7b9ad0693f3f26c3e48337aa744e67b7c79e3662/NixOS/modules/hardware/vr.nix#L57) is simple in that you replace the monado package for the service with it.

If you have suggestions on how to get this hooked up, I'm happy to hear them.
