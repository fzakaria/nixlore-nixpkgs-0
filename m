From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] agda: use `getBin Agda` instead of `Agda.bin`
Date: Wed, 16 Jul 2025 15:35:53 +0000
Message-ID: <425820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425820
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the wrapper work if `enableSeparateBinOutput` is off. Checked that `agda.tests.allPackages` still builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/425820
base-commit: 2c48e1cdd53840e909a278fda747786d00a88f1f
