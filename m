From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sunvox: added desktop entry for application launchers
Date: Sat, 25 Oct 2025 14:35:16 +0000
Message-ID: <455561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455561
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!

I've added a `.desktop` file for SunVox on Linux so it appears in application launchers.

Currently, SunVox installs the binary but doesn't provide a desktop entry, making it invisible to graphical launchers. I believe this would be a small QoL improvement at no additional cost. 

Please note that I could not find a proper icon file, so I haven't added one.

### Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality (appears in fuzzel)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/455561
base-commit: a033f62db92b52df2f6b88e8a21083df612bc94b
