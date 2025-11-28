From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/stdenv/platform-notes: update default minimum and SDK versions
Date: Fri, 28 Nov 2025 10:25:51 +0000
Message-ID: <465902.patch.367c040e7a1e@nixpkgs.nixlore.dev>
In-Reply-To: <465902@nixpkgs.nixlore.dev>
References: <465902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465902/commits/367c040e7a1eb40546a8dd4b7ea58d4845a24655
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cb151b37a105486d41cc3cc704d15d1c8be2cf5)
---
 doc/stdenv/platform-notes.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
index e8b99f234bba..2aeee55ba2cd 100644
--- a/doc/stdenv/platform-notes.chapter.md
+++ b/doc/stdenv/platform-notes.chapter.md
@@ -130,7 +130,7 @@ The current default version of the SDK and deployment target (minimum supported
 Because of the ways that minimum version and SDK can be changed that are not visible to Nix, they should be treated as lower bounds.
 If you need to parameterize over a specific version, create a function that takes the version as a parameter instead of relying on these attributes.
 
-On macOS, the `darwinMinVersion` and `darwinSdkVersion` are always the same, and are currently set to 11.3.
+On macOS, the `darwinMinVersion` is 14.0, and the `darwinSdkVersion` is 14.4.
 
 
 #### `xcrun` cannot find a binary {#sec-darwin-troubleshooting-xcrun}
