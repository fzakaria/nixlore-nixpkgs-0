From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome49Extensions are not imported in `all-packages.nix`
Date: Sun, 16 Nov 2025 19:24:02 +0000
Message-ID: <462333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462333
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk It seems like you forgot to add `gnome49Extensions` to `all-packages.nix`.

https://github.com/NixOS/nixpkgs/blob/7d259805ce045d90b54af9ccd6515ac9983b805d/pkgs/desktops/gnome/extensions/default.nix#L68-L79

https://github.com/NixOS/nixpkgs/blob/7d259805ce045d90b54af9ccd6515ac9983b805d/pkgs/top-level/all-packages.nix#L13318-L13330

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462333
