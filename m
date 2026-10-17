From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] gruut-ipa: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:38 +0000
Message-ID: <575218.patch.7d019b119989@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/7d019b119989310d52771e7bfe274ae44f7265e1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gruut-ipa/package.nix | 1 +
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gr/gruut-ipa/package.nix

diff --git a/pkgs/by-name/gr/gruut-ipa/package.nix b/pkgs/by-name/gr/gruut-ipa/package.nix
new file mode 100644
index 000000000000..0319846b2e9a
--- /dev/null
+++ b/pkgs/by-name/gr/gruut-ipa/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.gruut-ipa
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eacbf06e99a8..1377020ecd8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1921,8 +1921,6 @@ with pkgs;
     withXorg = false;
   };
 
-  gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
-
   gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
 
   haskell-language-server =
