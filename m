From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-25.05] freecad: 1.0.1 -> 1.0.2, various fixes
Date: Sat, 23 Aug 2025 16:52:05 +0000
Message-ID: <434327.c3217172433@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327#issuecomment-3217172433
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the lint; thanks for updating the PR title for me.

May I ask how exactly you are building (and which architecture you're on)? When I build with `nix-build -A freecad-qt6` on x86_64-linux (NixOS on WSL), then run any of `/nix/store/6jsjaadpr2695b5701r7fylmdwhjf2v1-freecad-1.0.2/bin/freecad`, `QT_QPA_PLATFORM=xcb /nix/store/6jsjaadpr2695b5701r7fylmdwhjf2v1-freecad-1.0.2/bin/freecad`, or `QT_QPA_PLATFORM=wayland /nix/store/6jsjaadpr2695b5701r7fylmdwhjf2v1-freecad-1.0.2/bin/freecad`, it launches and opens a file perfectly for me.

https://github.com/user-attachments/assets/d80274c4-a681-49e9-bc44-1913216eaf05
