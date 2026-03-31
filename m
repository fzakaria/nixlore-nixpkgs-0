From: "Parthiv Krishna" <nixpkgs@parthiv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librechat: patch publicPath to match uploads/imageOutput
Date: Tue, 31 Mar 2026 13:04:45 +0000
Message-ID: <505346.patch.c5a9586df124@nixpkgs.nixlore.dev>
In-Reply-To: <505346@nixpkgs.nixlore.dev>
References: <505346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505346/commits/c5a9586df1249f45ac8c07b062970094d09f92f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9da6c0881b4f2c708dcc616a4c2065e6df9c5c94)
---
 pkgs/by-name/li/librechat/0003-upload-paths.patch | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librechat/0003-upload-paths.patch b/pkgs/by-name/li/librechat/0003-upload-paths.patch
index 50ec5380c545..cbba178f2bf9 100644
--- a/pkgs/by-name/li/librechat/0003-upload-paths.patch
+++ b/pkgs/by-name/li/librechat/0003-upload-paths.patch
@@ -10,7 +10,8 @@ index 165e9e6..fc85083 100644
 +  uploads: path.resolve('.', 'uploads'),
    clientPath: path.resolve(__dirname, '..', '..', 'client'),
    dist: path.resolve(__dirname, '..', '..', 'client', 'dist'),
-   publicPath: path.resolve(__dirname, '..', '..', 'client', 'public'),
+-  publicPath: path.resolve(__dirname, '..', '..', 'client', 'public'),
++  publicPath: path.resolve('.'),
    fonts: path.resolve(__dirname, '..', '..', 'client', 'public', 'fonts'),
    assets: path.resolve(__dirname, '..', '..', 'client', 'public', 'assets'),
 -  imageOutput: path.resolve(__dirname, '..', '..', 'client', 'public', 'images'),
