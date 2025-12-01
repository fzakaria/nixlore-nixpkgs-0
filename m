From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnumake: doesn't install `gmake` symlink
Date: Mon, 01 Dec 2025 18:29:17 +0000
Message-ID: <466390.c3598208866@nixpkgs.nixlore.dev>
In-Reply-To: <466390@nixpkgs.nixlore.dev>
References: <466390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466390#issuecomment-3598208866
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make` on Darwin is GNU Make (when you have developer tools installed), but it’s GNU Make 3.81 from 2006, so it probably doesn’t work well either way. In general `nix shell` on developer tools like that is not really supported; you are meant to use a proper Nix build environment with `nix develop`/`nix-shell`/`direnv`/etc., which will then include our packaged Make.
