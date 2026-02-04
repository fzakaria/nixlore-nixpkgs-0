From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sish: add support for darwin
Date: Wed, 04 Feb 2026 17:35:43 +0000
Message-ID: <486990.patch.d03949a62a2d@nixpkgs.nixlore.dev>
In-Reply-To: <486990@nixpkgs.nixlore.dev>
References: <486990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486990/commits/d03949a62a2dd064286b6204553e74c181799f00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sish/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/sish/package.nix b/pkgs/by-name/si/sish/package.nix
index 4ed884652cd4..e7558bb40237 100644
--- a/pkgs/by-name/si/sish/package.nix
+++ b/pkgs/by-name/si/sish/package.nix
@@ -16,6 +16,8 @@ buildGoModule (finalAttrs: {
     hash = "sha256-AHMga+5JLowaBJ2BvCWWamSrQNem4unIwuxd8D8vDsQ=";
   };
 
+  __darwinAllowLocalNetworking = true;
+
   vendorHash = "sha256-1MojbM5MsJzhrUWLyQuTw7rBvDdAaQonpkCpuJz9EHA=";
 
   ldflags = [
