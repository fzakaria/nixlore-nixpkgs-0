From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] windows.mingw_w64_headers: Update meta block
Date: Thu, 31 Jul 2025 19:51:14 +0000
Message-ID: <429938.patch.915fc1f3a564@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/915fc1f3a564e607a6d980c31ace92a95df42397
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/headers.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index 34d9a37b6217..abcf07bd374e 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -23,6 +23,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    downloadPage = "https://sourceforge.net/projects/mingw/files/Other/UserContributed/regex/";
+    description = "Collection of headers and libraries for building native Windows applications";
+    license = lib.licenses.publicDomain;
     platforms = lib.platforms.windows;
+    teams = [ lib.teams.windows ];
   };
 })
