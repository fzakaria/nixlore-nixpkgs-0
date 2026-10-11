From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrift: enable structuredAttrs
Date: Sun, 11 Oct 2026 20:58:57 +0000
Message-ID: <572962.patch.6354ae8bb5b3@nixpkgs.nixlore.dev>
In-Reply-To: <572962@nixpkgs.nixlore.dev>
References: <572962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572962/commits/6354ae8bb5b3fac241ec2fadf79a51ddae7e2bfa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 14bd0ed0f1ed..b98b3a536906 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -116,6 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelChecking = false;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for scalable cross-language services";
     mainProgram = "thrift";
