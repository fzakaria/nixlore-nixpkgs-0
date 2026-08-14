From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchItchIo: enable strictDeps
Date: Fri, 14 Aug 2026 20:27:48 +0000
Message-ID: <552758.patch.e67458dce31e@nixpkgs.nixlore.dev>
In-Reply-To: <552758@nixpkgs.nixlore.dev>
References: <552758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552758/commits/e67458dce31eca5ac18dcd15eb6de200c634b94c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchitchio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/fetchitchio/default.nix b/pkgs/build-support/fetchitchio/default.nix
index de45996c3ac1..0b27914eb8e4 100644
--- a/pkgs/build-support/fetchitchio/default.nix
+++ b/pkgs/build-support/fetchitchio/default.nix
@@ -85,6 +85,8 @@ lib.extendMkDerivation {
         ]
         ++ nativeBuildInputs;
 
+        strictDeps = true;
+
         inherit preferLocalBuild;
 
         # ENV
