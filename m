From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.tailwind: Remove override
Date: Fri, 13 Feb 2026 00:28:31 +0000
Message-ID: <489965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489965
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to #489959 it is my responsibility to do something about `haskellPackages.tailwind` depending on `pkgs.nodePackages."@tailwindcss/*"`.

I have no capacity or interest to maintain `haskellPackages.tailwind` so I am removing the override.

This breaks `haskellPackages.tailwind`, which at least seems to compiling rn.

If anyone cares about this package I’d be happy for them to find a better solution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489965
base-commit: 32503a1ab268b45c862edd4969456618a93a2719
