From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyautogui fails on darwin: Make xvfb-run a dependency on Linux only
Date: Tue, 12 Aug 2025 09:27:49 +0000
Message-ID: <433049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433049
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xvfb-run is linux-specific, so this check: https://github.com/NixOS/nixpkgs/blob/1f32900b8ef79180c2f2039116d357df55daed35/pkgs/development/python-modules/pyautogui/default.nix#L29 fails on darwin (possibly also freebsd/windows).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433049
