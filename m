From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/testing: expose options
Date: Tue, 08 Sep 2026 13:53:37 +0000
Message-ID: <561271.patch.ed78e81f5267@nixpkgs.nixlore.dev>
In-Reply-To: <561271@nixpkgs.nixlore.dev>
References: <561271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561271/commits/ed78e81f52671dc879eeb89e71ffb674c2f89019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/run.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index f97489f67be5..80edde157601 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -195,6 +195,7 @@ in
 
     # useful for inspection (debugging / exploration)
     passthru.config = config;
+    passthru.options = options;
 
     /**
       For discoverTests only. Deprecated. Will be removed when discoverTests can be removed from NixOS all-tests.nix.
