From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trilium: unfree since version v0.96.0
Date: Mon, 17 Aug 2026 22:03:08 +0000
Message-ID: <553730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553730
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The short reasoning is: Since commit TriliumNext/Trilium@3b579a3, the prebuilt binary release of Trilium includes the proprietary dependency `ckeditor5-premium-features`. This makes the release as downloaded from GitHub proprietary & possibly even illegal to distribute because of the combination of built AGPL source code with a non-AGPL-compatible dependency.

I made a longer explanation available in TriliumNext/Trilium#11066.

This commit in Trilium was first released with Trilium v0.96.0, hence after nixpkgs commit 6df8c1946dd6ded181a78e406de4e49170508a3a from over 1 year ago, this unfree version was being served by Hydra.

I created the PR #553729 to reflect this change for future versions & will also work towards that PR being backported to NixOS 26.05.

Are there any other steps required to be completed?

To notify the maintainers of the package on this issue: @eliandoran @FliegendeWurst

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553730
