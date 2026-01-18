From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seperate libreoffice help into its own package
Date: Sun, 18 Jan 2026 16:37:10 +0000
Message-ID: <481360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481360
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the libreoffice takes 1.4GB on my system and the help files take more than 800MB. Though there is a `withHelp` option, it requires a rebuild of this large package to disable it. It would be better to seperate the help files into its own package and bundle it with the main program in the wrapper.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481360
