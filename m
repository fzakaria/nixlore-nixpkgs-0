From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghstack: 0.9.4 -> 0.11.0
Date: Sun, 24 Aug 2025 21:33:50 +0000
Message-ID: <436582.patch.798b5a2f8013@nixpkgs.nixlore.dev>
In-Reply-To: <436582@nixpkgs.nixlore.dev>
References: <436582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436582/commits/798b5a2f801318c4be156f5be12eaa407b479acc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghstack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
index c78f8adaaa5a..569178dd63e3 100644
--- a/pkgs/by-name/gh/ghstack/package.nix
+++ b/pkgs/by-name/gh/ghstack/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "ghstack";
-  version = "0.9.4";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
