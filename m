From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocryptfs: enable structuredAttrs
Date: Sat, 28 Nov 2026 22:51:44 +0000
Message-ID: <594766.patch.3288b85607e3@nixpkgs.nixlore.dev>
In-Reply-To: <594766@nixpkgs.nixlore.dev>
References: <594766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594766/commits/3288b85607e3a96850850b27a03ad4282c2e7358
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocryptfs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gocryptfs/package.nix b/pkgs/by-name/go/gocryptfs/package.nix
index 26d38ef9045c..25d5ef71150b 100644
--- a/pkgs/by-name/go/gocryptfs/package.nix
+++ b/pkgs/by-name/go/gocryptfs/package.nix
@@ -14,6 +14,8 @@ buildGoModule (finalAttrs: {
   pname = "gocryptfs";
   version = "2.7.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "rfjakob";
     repo = "gocryptfs";
