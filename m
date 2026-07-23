From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-imap-mailstat-exporter: 0.7.1 -> 0.7.2
Date: Thu, 23 Jul 2026 11:31:31 +0000
Message-ID: <544840.patch.9d1bbdedb54e@nixpkgs.nixlore.dev>
In-Reply-To: <544840@nixpkgs.nixlore.dev>
References: <544840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544840/commits/9d1bbdedb54e20cb66d18124edf47d28de723896
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-imap-mailstat-exporter/package.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
index 104b52d01c0f..51562b7b6662 100644
--- a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "imap-mailstat-exporter";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "bt909";
     repo = "imap-mailstat-exporter";
     tag = "${version}";
-    hash = "sha256-dinHRHoTVc/0Lu+TzzmfoCyoDZQQhXw8AOlgbH46hm0=";
+    hash = "sha256-Q+Q7Q9zjJlp83FQ65yqi8eWO02+VkCXlYFRA66yptiE=";
   };
 
-  vendorHash = "sha256-k3FjfIaNm6408I4uqmJpZsGgMiHel+NUtBclbGKTtZ4=";
+  vendorHash = "sha256-9rxlXhlQ269E6xtreMrDphqscaZj+IrfsNmssF/C78U=";
 
   nativeBuildInputs = [ installShellFiles ];
 
