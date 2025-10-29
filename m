From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytcc: disable additional tests that shell out to commands
Date: Wed, 29 Oct 2025 02:36:15 +0000
Message-ID: <456651.patch.242f7edbf379@nixpkgs.nixlore.dev>
In-Reply-To: <456651@nixpkgs.nixlore.dev>
References: <456651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456651/commits/242f7edbf379616a9a84577f0f8ed4c404a170e5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytcc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/yt/ytcc/package.nix b/pkgs/by-name/yt/ytcc/package.nix
index 34adb6af4991..9e2288d7c48a 100644
--- a/pkgs/by-name/yt/ytcc/package.nix
+++ b/pkgs/by-name/yt/ytcc/package.nix
@@ -60,6 +60,8 @@ python3Packages.buildPythonApplication {
     "test_update"
     "test_download"
     "test_comma_list_error"
+    "test_cleanup"
+    "test_pipe_mark"
   ];
 
   postInstall = ''
