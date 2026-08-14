From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gogcli: 0.29.0 -> 0.36.0
Date: Fri, 14 Aug 2026 16:45:44 +0000
Message-ID: <552706.patch.f56d868f6e64@nixpkgs.nixlore.dev>
In-Reply-To: <552706@nixpkgs.nixlore.dev>
References: <552706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552706/commits/f56d868f6e64e132caf0a8ccf1373941b598e579
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openclaw/gogcli/compare/v0.29.0...v0.36.0

Assisted-by: pi (openai-codex/gpt-5.6-sol)
---
 pkgs/by-name/go/gogcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index a0ae754eef07..6f157fb88ec5 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gogcli";
-  version = "0.29.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JunPpEzbNp00uEiJ7AzouXyzFwyNLehLU7mwL3eh4bM=";
+    hash = "sha256-7XfjpAzUHH1VUJzgllKa/4GvQZhTCX8TePTXRB+oJRE=";
   };
 
-  vendorHash = "sha256-JrRIUYpw2lAD0ezi0HTZvS42OS7vP8DAHU3m0u3eCbM=";
+  vendorHash = "sha256-+Nbuwok3dY/82gUDKeGgrC0F1ZqXSW8IpV6Q1yzIPvo=";
 
   subPackages = [ "cmd/gog" ];
 
