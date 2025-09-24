From: "vernalan" <151489013+vernalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yt-dlp: 2025.09.05 -> 2025.09.23
Date: Wed, 24 Sep 2025 18:06:49 +0000
Message-ID: <445850.patch.db0b34fc917b@nixpkgs.nixlore.dev>
In-Reply-To: <445850@nixpkgs.nixlore.dev>
References: <445850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445850/commits/db0b34fc917bf9d80e3cbf5d5356b22dab892167
X-GitHub-Login: vernalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 8eb6e307a551..132c60e71fc4 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -19,14 +19,14 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.09.05";
+  version = "2025.09.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yt-dlp";
     repo = "yt-dlp";
     tag = version;
-    hash = "sha256-9y6OUVm6hNTTi5FFmd9DHcmAMrvSmDD+4kDe00aMTDI=";
+    hash = "sha256-1a6xmzn6v8lpfvnvidwx9hqsigs82kzn4c2fyl3aadjqf6zhwbxs";
   };
 
   postPatch = ''
