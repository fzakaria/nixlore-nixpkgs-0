From: "Tobias Berger" <toby@tobot.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libation: Add libsecret
Date: Tue, 11 Aug 2026 11:07:49 +0000
Message-ID: <551440.patch.0753bb9e9ca8@nixpkgs.nixlore.dev>
In-Reply-To: <551440@nixpkgs.nixlore.dev>
References: <551440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551440/commits/0753bb9e9ca8472b62f6ea3b7741e8a6c5ebd150
X-GitHub-Login: Toby222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libation/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
index cda0986ea569..335671ae533a 100644
--- a/pkgs/by-name/li/libation/package.nix
+++ b/pkgs/by-name/li/libation/package.nix
@@ -10,6 +10,7 @@
   gtk3,
   libxrandr,
   libxi,
+  libsecret,
   libxcursor,
   nix-update-script,
 }:
@@ -57,6 +58,8 @@ buildDotnetModule rec {
     gtk3
     # For web view (login dialog); loaded via P/Invoke at runtime
     glib
+    # For encrypting secrets
+    libsecret
   ];
 
   postInstall = ''
