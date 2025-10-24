From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: set withWayland to isLinux
Date: Fri, 24 Oct 2025 13:37:52 +0000
Message-ID: <455171.c3443207455@nixpkgs.nixlore.dev>
In-Reply-To: <455171@nixpkgs.nixlore.dev>
References: <455171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455171#issuecomment-3443207455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically change https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/wayland/default.nix#L110 to a list and badPlatforms.
