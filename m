From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] waveterm: mark as insecure for EOL Electron
Date: Fri, 14 Aug 2026 19:53:44 +0000
Message-ID: <552746.patch.44a1571157b9@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/44a1571157b9b01e39d7b36a180154c921900a68
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 5fa0b5fc964e..ba753bd16a11 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -47,6 +47,10 @@ let
       "x86_64-darwin"
     ];
     maintainers = [ ];
+    # https://github.com/wavetermdev/waveterm/blob/f6c47f9da51b1ed8bf9da65988cba433d40f8029/package.json#L52
+    knownVulnerabilities = [
+      "Uses EOL Electron 38"
+    ];
   };
 
   linux = stdenv.mkDerivation {
