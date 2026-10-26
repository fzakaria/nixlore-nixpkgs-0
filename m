From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chipsec: add changelog to meta
Date: Mon, 26 Oct 2026 21:42:19 +0000
Message-ID: <579402.patch.78f2b695f152@nixpkgs.nixlore.dev>
In-Reply-To: <579402@nixpkgs.nixlore.dev>
References: <579402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579402/commits/78f2b695f152133c5a9c9e06835460d53170639d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chipsec/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chipsec/package.nix b/pkgs/by-name/ch/chipsec/package.nix
index 9196cd8c199b..0eebe59d089d 100644
--- a/pkgs/by-name/ch/chipsec/package.nix
+++ b/pkgs/by-name/ch/chipsec/package.nix
@@ -76,6 +76,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     '';
     license = lib.licenses.gpl2Only;
     homepage = "https://github.com/chipsec/chipsec";
+    changelog = "https://github.com/chipsec/chipsec/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [
       johnazoidberg
       erdnaxe
