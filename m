From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: init at 0.0.15
Date: Sat, 07 Mar 2026 07:00:01 +0000
Message-ID: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add a new `t3code` package for pingdotgg/t3code
- build the upstream web UI and server from source with Bun
- install a `t3code` wrapper and mark `imalison` as maintainer

## Testing
- nix-build -A t3code
- ./result/bin/t3code --version
- timeout 5s ./result/bin/t3code --no-browser --port 48001

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497465
base-commit: cd17fc7d5ea9870e0d0d18e0010851e239f7ebf5
