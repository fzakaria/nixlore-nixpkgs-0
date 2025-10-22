From: "Sav Tripodi" <42227195+savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/README.md: change name to handle
Date: Wed, 22 Oct 2025 07:56:34 +0000
Message-ID: <454476.patch.65063ce78b66@nixpkgs.nixlore.dev>
In-Reply-To: <454476@nixpkgs.nixlore.dev>
References: <454476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454476/commits/65063ce78b66098131dd5218189d95d990f38562
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the CONTRIBUTING.md docs the standard is to use the handle not
the name, per refer to:
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

Updated to ensure the documentation aligns.
---
 maintainers/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 1bcaaea1a5c3..3264e57d9f2b 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -32,7 +32,7 @@ Commit access to the Nixpkgs repository is not required for that.
 In order to do so, add yourself to the [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired package's `meta.maintainers` list, and send a PR with the changes.
 
 If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), make your change to
-`maintainer-list.nix` in a separate commit titled `maintainers: add <name>`.
+`maintainer-list.nix` in a separate commit titled `maintainers: add <handle>`.
 
 ### Losing maintainer status
 
