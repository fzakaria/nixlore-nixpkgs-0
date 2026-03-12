From: "Victor Nova" <lostfreeman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnetCorePackages.androidWorkload_10_0: add lostmsu as maintainer
Date: Thu, 12 Mar 2026 13:55:23 +0000
Message-ID: <499272.patch.6e7646b20d0b@nixpkgs.nixlore.dev>
In-Reply-To: <499272@nixpkgs.nixlore.dev>
References: <499272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499272/commits/6e7646b20d0bb64c774904f08a9dedcb01763b77
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/android-workload.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/android-workload.nix b/pkgs/development/compilers/dotnet/android-workload.nix
index f35f8caa2cb0..5efa4f3fb93e 100644
--- a/pkgs/development/compilers/dotnet/android-workload.nix
+++ b/pkgs/development/compilers/dotnet/android-workload.nix
@@ -401,6 +401,7 @@ EOF
     description = ".NET SDK 10 Android workload packs for NixOS";
     homepage = "https://github.com/dotnet/android";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lostmsu ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [
       binaryBytecode
