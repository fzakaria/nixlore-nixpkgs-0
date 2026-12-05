From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odo: enable structuredAttrs
Date: Sat, 05 Dec 2026 23:09:02 +0000
Message-ID: <598129.patch.f95f1d710ce7@nixpkgs.nixlore.dev>
In-Reply-To: <598129@nixpkgs.nixlore.dev>
References: <598129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598129/commits/f95f1d710ce7132a0f93cbfae59e688d36f7373c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odo/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/od/odo/package.nix b/pkgs/by-name/od/odo/package.nix
index 8dcf8d246ebb..46164c8aad7e 100644
--- a/pkgs/by-name/od/odo/package.nix
+++ b/pkgs/by-name/od/odo/package.nix
@@ -34,6 +34,8 @@ buildGoModule (finalAttrs: {
     version = "v${finalAttrs.version}";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Developer-focused CLI for OpenShift and Kubernetes";
     mainProgram = "odo";
