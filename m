From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: UI scaling issue
Date: Fri, 06 Feb 2026 15:39:32 +0000
Message-ID: <487639.c3861108278@nixpkgs.nixlore.dev>
In-Reply-To: <487639@nixpkgs.nixlore.dev>
References: <487639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487639#issuecomment-3861108278
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works to scale it up:
`QT_SCALE_FACTOR=2 nix run github:NixOS/nixpkgs/pull/487626/head#linphone`

via DPI it works as well:
`QT_WAYLAND_FORCE_DPI=192 nix run github:NixOS/nixpkgs/pull/487626/head#linphone`

This is how it looks with `scale 2.5`

https://github.com/user-attachments/assets/76d8cfbc-1d98-472c-936c-3e71c9a7571d
