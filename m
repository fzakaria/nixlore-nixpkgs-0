From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canaille: 0.4.3 -> 0.4.5
Date: Wed, 09 Dec 2026 12:20:11 +0000
Message-ID: <599802.patch.f5de8a31556c@nixpkgs.nixlore.dev>
In-Reply-To: <599802@nixpkgs.nixlore.dev>
References: <599802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599802/commits/f5de8a31556c474298147a1100772a13137cfdf5
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/yaal/canaille/-/blob/0.4.5/CHANGES.rst?ref_type=tags
---
 pkgs/by-name/ca/canaille/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
index b3b5b17d5ebe..52cba5ce6013 100644
--- a/pkgs/by-name/ca/canaille/package.nix
+++ b/pkgs/by-name/ca/canaille/package.nix
@@ -16,12 +16,12 @@ let
       wtforms = prev.wtforms_3_3;
     };
   };
-  version = "0.4.3";
+  version = "0.4.5";
   src = fetchFromGitLab {
     owner = "yaal";
     repo = "canaille";
     tag = version;
-    hash = "sha256-n1CSpbl5KfB/IRXPbUOaFcrlKcEGhM7E4yGN0ulSB3Y=";
+    hash = "sha256-ovCd0hb7BFWfPsrU2MZAvfHxtDhNV7q6Tk4PvYhctok=";
   };
   # Canaille uses it's own build hook to fetch NPM dependencies,
   # so we just use that instead of fetchNpmDeps
