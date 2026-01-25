From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita6: init at 6.0.0-prealpha-5a2359089a
Date: Sun, 25 Jan 2026 14:42:01 +0000
Message-ID: <471326.c3796757281@nixpkgs.nixlore.dev>
In-Reply-To: <471326@nixpkgs.nixlore.dev>
References: <471326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471326#issuecomment-3796757281
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this worked for me. I cloned the fork + branch, did `NIX_PKGS=./clone nix-shell -p krita6`, then did `DISPLAY= QT_QPA_PLATFORM=wayland krita`.

I haven't tested much, but it starts, the mouse movement is snappy, no more xwayland-satellite crashes, etc, so I think it's all good.
