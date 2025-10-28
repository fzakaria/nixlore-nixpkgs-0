From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_latest-libre: 19835 -> 19872
Date: Tue, 28 Oct 2025 13:53:12 +0000
Message-ID: <456460.patch.006181fa92b6@nixpkgs.nixlore.dev>
In-Reply-To: <456460@nixpkgs.nixlore.dev>
References: <456460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456460/commits/006181fa92b69e79fb7f90522f8b362d19c3d4d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't appear to be any changelogs possible for these scripts. Sad.

Running `nix-build -A nixosTests.kernel-generic.linux_libre` succeeds.

(cherry picked from commit 9360f6151ef1cdda0aad0117a1c2356dcf4f3311)
---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index 35bd7a3ba5a1..ca752ab6c8fa 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -5,8 +5,8 @@
   linux,
   scripts ? fetchsvn {
     url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
-    rev = "19835";
-    hash = "sha256-5usyLmlTr5nlM+/uWPQepzhhNSLi3Hol1BfnWb9CFws=";
+    rev = "19872";
+    hash = "sha256-zbs5iWCaDtwovJLHnBlHfDBZ2DbggToRj3YZ5Nbx/RM=";
   },
   ...
 }@args:
