From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualboxWithExtpack: refactor to avoid building virtualbox
Date: Mon, 03 Nov 2025 07:53:08 +0000
Message-ID: <458017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458017
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because `virtualboxWithExtpack` has unfree components, it cannot be built on Hydra and cached. However building it is as heavy as building `virtualbox`, which is not very desirable for end users. Perhaps we should refactor this package to make it so that the end users can utilize the binary cache of `virtualbox` package.

CC @svanderburg @FriedrichAltheide @blitz.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458017
