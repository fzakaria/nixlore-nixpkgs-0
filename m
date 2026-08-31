From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: discourage upstream developers from submitting their own projects
Date: Mon, 31 Aug 2026 23:22:37 +0000
Message-ID: <558617.patch.1824c3f08797@nixpkgs.nixlore.dev>
In-Reply-To: <558617@nixpkgs.nixlore.dev>
References: <558617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558617/commits/1824c3f08797c6e524cf783559a9b65c069e870a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index e204ac139b25..a6a952bc0a47 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -49,6 +49,11 @@ Before adding a new package, please consider the following questions:
 
 If any of these questions' answer is no, then you should probably not add the package.
 
+> [!NOTE]
+> Many upstream developers submit their own projects for inclusion in Nixpkgs.
+> While these PRs are welcomed, this is often a sign that the package doesn't yet meet the userbase requirements.
+> Consider waiting for another user of your project to submit it instead.
+
 Special care has to be taken with security-critical software components.
 Because entries in the Nix store are inert and do nothing by themselves, packages should be considered by their intended use, e.g. when used together with a NixOS module.
 
