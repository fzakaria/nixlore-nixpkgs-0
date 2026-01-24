From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-opnsense-exporter: 0.0.11 -> 0.0.12
Date: Sat, 24 Jan 2026 20:44:43 +0000
Message-ID: <483459.patch.72a6520135d7@nixpkgs.nixlore.dev>
In-Reply-To: <483459@nixpkgs.nixlore.dev>
References: <483459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483459/commits/72a6520135d77cf6eede8afeba79f5bcf03d9b24
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-opnsense-exporter/package.nix        | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
index 000b457cddeb..6997aa43e1d7 100644
--- a/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-opnsense-exporter/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "prometheus-opnsense-exporter";
-  version = "0.0.11";
+  version = "0.0.12";
 
   src = fetchFromGitHub {
-    owner = "athennamind";
+    owner = "AthennaMind";
     repo = "opnsense-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j16ATUeFqPiPElUqCPwylcujN/qiD9GrrBOXelAbgNs=";
+    hash = "sha256-k+o7zvCJypzbBdZQWlTosauvdk1E207H75+fjtE/Ckk=";
   };
 
   ldflags = [
@@ -29,9 +29,9 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   meta = {
     changelog = "https://github.com/AthennaMind/opnsense-exporter/releases/tag/v${finalAttrs.version}";
-    homepage = "https://githbub.com/AthennaMind/opnsense-exporter";
+    homepage = "https://github.com/AthennaMind/opnsense-exporter";
     description = "Prometheus exporter for opnsense firewall appliances";
-    license = lib.licenses.mit;
+    license = lib.licenses.asl20;
     mainProgram = "opnsense-exporter";
     maintainers = with lib.maintainers; [ paepcke ];
   };
