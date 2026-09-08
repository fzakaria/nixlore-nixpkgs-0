From: "Kaj Kowalski" <info@kajkowalski.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] actionlint: add kjanat as maintainer
Date: Tue, 08 Sep 2026 22:16:48 +0000
Message-ID: <561437.patch.ac3c547cfd58@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437/commits/ac3c547cfd58d0dbc53d53175715816cd6796c7a
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actionlint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
index 4c5c6ea94aeb..b32a4c3b9dc4 100644
--- a/pkgs/by-name/ac/actionlint/package.nix
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -85,7 +85,10 @@ buildGoModule (finalAttrs: {
     description = "Static checker for GitHub Actions workflow files";
     changelog = "https://github.com/kjanat/actionlint/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ voidlily ];
+    maintainers = with lib.maintainers; [
+      kjanat
+      voidlily
+    ];
     mainProgram = "actionlint";
   };
 })
