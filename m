From: "nexialogica" <nexialogica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: widevine-cdm: x86 Google CDN returns 404
Date: Sat, 23 Aug 2025 15:39:03 +0000
Message-ID: <435671.c3217122016@nixpkgs.nixlore.dev>
In-Reply-To: <435671@nixpkgs.nixlore.dev>
References: <435671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435671#issuecomment-3217122016
X-GitHub-Login: nexialogica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Discord" method did not work for me. What did work:

In `nix repl`

    :l <nixpkgs>
    :b fetchzip { url = "https://web.archive.org/web/20250725071306/https://dl.google.com/widevine-cdm/4.10.2891.0-linux-x64.zip"; hash = "sha256-ZO6FmqJUnB9VEJ7caJt58ym8eB3/fDATri3iOWCULRI="; stripRoot = false; }
