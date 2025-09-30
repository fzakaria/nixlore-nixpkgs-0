From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [kernel] 6.16.9 - x1 carbon gen 13 not booting
Date: Tue, 30 Sep 2025 04:46:33 +0000
Message-ID: <447381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447381
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating from 6.16.8 -> 6.16.9, X1 Carbon Gen 13 freezes quickly after stage 2 starts (right after LUKS decryption). Confirmed downgrading the kernel to 6.16.8 and using nixpkgs-unstable for everything else works, but using latest kernel from unstable doesn't.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447381
