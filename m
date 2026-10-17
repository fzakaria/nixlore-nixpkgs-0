From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] blacken-docs: migrate to by-name
Date: Sat, 17 Oct 2026 11:37:29 +0000
Message-ID: <575218.patch.9f83776a902d@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/9f83776a902d0049ede102778827540768230ff2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blacken-docs/package.nix | 1 +
 pkgs/top-level/all-packages.nix          | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bl/blacken-docs/package.nix

diff --git a/pkgs/by-name/bl/blacken-docs/package.nix b/pkgs/by-name/bl/blacken-docs/package.nix
new file mode 100644
index 000000000000..ec120e2619cc
--- /dev/null
+++ b/pkgs/by-name/bl/blacken-docs/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.blacken-docs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 940382a9ac37..ae68116df740 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1642,8 +1642,6 @@ with pkgs;
         { };
   };
 
-  blacken-docs = with python3Packages; toPythonApplication blacken-docs;
-
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
 
   aiovban-pyaudio = python3Packages.toPythonApplication python3Packages.aiovban-pyaudio;
