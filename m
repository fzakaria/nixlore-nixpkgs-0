From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_latest-libre: 19872 -> 19884
Date: Wed, 01 Oct 2025 06:52:35 +0000
Message-ID: <447657.patch.3e007026daa9@nixpkgs.nixlore.dev>
In-Reply-To: <447657@nixpkgs.nixlore.dev>
References: <447657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447657/commits/3e007026daa9fc39f288fe2660fb7971bd5c4329
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index e5e2b8aee674..6779ac7fb90b 100644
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
