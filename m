From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.canopen: enable darwin
Date: Tue, 30 Sep 2025 06:39:32 +0000
Message-ID: <447390.patch.50868e4a73c3@nixpkgs.nixlore.dev>
In-Reply-To: <447390@nixpkgs.nixlore.dev>
References: <447390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447390/commits/50868e4a73c3f12505ae03f1f252a70a2521a4f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/canopen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/canopen/default.nix b/pkgs/development/python-modules/canopen/default.nix
index 0a2ec5b2093d..9b7cff62808c 100644
--- a/pkgs/development/python-modules/canopen/default.nix
+++ b/pkgs/development/python-modules/canopen/default.nix
@@ -18,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-IKhLxJizTa3XnOzkZ9O74ZWRwcAqjzkzG8xgZcTYsus=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   build-system = [ setuptools-scm ];
 
   dependencies = [ python-can ];
