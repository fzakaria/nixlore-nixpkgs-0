From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitleaks: modernize
Date: Sun, 30 Nov 2025 15:21:22 +0000
Message-ID: <466590.patch.dade0607811d@nixpkgs.nixlore.dev>
In-Reply-To: <466590@nixpkgs.nixlore.dev>
References: <466590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466590/commits/dade0607811dade68ea2847b9f8e59bf5276a26d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitleaks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix
index 5d4abc642e48..0bee5d7d80c7 100644
--- a/pkgs/by-name/gi/gitleaks/package.nix
+++ b/pkgs/by-name/gi/gitleaks/package.nix
@@ -53,8 +53,8 @@ buildGoModule rec {
       API keys and tokens in git repos.
     '';
     homepage = "https://github.com/gitleaks/gitleaks";
-    changelog = "https://github.com/gitleaks/gitleaks/releases/tag/v${version}";
-    license = with lib.licenses; [ mit ];
+    changelog = "https://github.com/gitleaks/gitleaks/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       fab
       friedow
