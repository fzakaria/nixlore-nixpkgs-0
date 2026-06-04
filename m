From: "MrSnowy" <snow@mrsnowy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add MrSnowy
Date: Thu, 04 Jun 2026 15:37:42 +0000
Message-ID: <528005.patch.f4e9b3c107ca@nixpkgs.nixlore.dev>
In-Reply-To: <528005@nixpkgs.nixlore.dev>
References: <528005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528005/commits/f4e9b3c107ca473ca11409d45e05c4062bbc8e9c
X-GitHub-Login: MrSn0wy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added MrSnowy as a maintainer, for the pgdog nixos module.
---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0ec49e7e203e..3e18d9298944 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18671,6 +18671,14 @@
     githubId = 66489839;
     name = "MrSmör";
   };
+  MrSnowy = {
+    name = "Snowy";
+    github = "MrSn0wy";
+    githubId = 61592704;
+
+    email = "snow@mrsnowy.dev";
+    keys = [ { fingerprint = "D40C E157 9C09 BFD7 EF4A  B7E6 3125 0420 8343 10B5"; } ];
+  };
   MrSom3body = {
     email = "nix@sndh.dev";
     matrix = "@mrsom3body:matrix.org";
