From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prometheus: Set `proxyVendor` for Go workspace in 3.10.0
Date: Thu, 26 Feb 2026 09:30:12 +0000
Message-ID: <494305.patch.7053bc50c02e@nixpkgs.nixlore.dev>
In-Reply-To: <494305@nixpkgs.nixlore.dev>
References: <494305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494305/commits/7053bc50c02e9edd24cbffa470e87e8bf44c82cc
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index 7388b7a2bf94..447956b6f3da 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -90,6 +90,8 @@ buildGoModule (finalAttrs: {
     src
     ;
 
+  proxyVendor = true;
+
   outputs = [
     "out"
     "doc"
