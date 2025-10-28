From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_latest-libre: 19872 -> 19884
Date: Tue, 28 Oct 2025 14:21:41 +0000
Message-ID: <456465.patch.761b74c4cec5@nixpkgs.nixlore.dev>
In-Reply-To: <456465@nixpkgs.nixlore.dev>
References: <456465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456465/commits/761b74c4cec531f88736da4c360eddded94d483c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index ca752ab6c8fa..d3b0bf23afcf 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -5,8 +5,8 @@
   linux,
   scripts ? fetchsvn {
     url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
-    rev = "19872";
-    hash = "sha256-zbs5iWCaDtwovJLHnBlHfDBZ2DbggToRj3YZ5Nbx/RM=";
+    rev = "19884";
+    hash = "sha256-HoZpRk2bMNcxYF4YkeETjnJVllfRWOC0a7WkKsfw9IY=";
   },
   ...
 }@args:
