From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixVersions.nix_2_28: unbreak builds"
Date: Thu, 01 Jan 2026 19:58:13 +0000
Message-ID: <476006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476006
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#475643 as it caused a build breakage on Linux systems.
This approach cannot work as-is due to the existence of unsandboxed Linux systems. I would edit the commit message to add the reason for the revert, unfortunately, I'm unable to check out the branch properly and change the commit message.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476006
base-commit: 3f988e50984a5ea1be7237f733bc7066188cfaba
