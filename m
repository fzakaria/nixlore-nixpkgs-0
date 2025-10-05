From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs-lib.formats: add missing parameter comment for `mkStructuredType`
Date: Sun, 05 Oct 2025 14:33:28 +0000
Message-ID: <448871.patch.f2636ab9403a@nixpkgs.nixlore.dev>
In-Reply-To: <448871@nixpkgs.nixlore.dev>
References: <448871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448871/commits/f2636ab9403a72c98264ffd2f550b5a6e17b95e0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 25d13d367d99..740d3f783834 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -63,6 +63,7 @@ let
 
     Parameters:
     - typeName: String describing the format (e.g. "JSON", "YAML", "XML")
+    - nullable: Whether the structured value type allows `null` values.
 
     Returns a type suitable for structured data formats that supports:
     - Basic types: boolean, integer, float, string, path
