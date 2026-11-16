From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-imap-mailstat-exporter: 0.7.2 -> 0.7.6
Date: Mon, 16 Nov 2026 05:41:34 +0000
Message-ID: <588905.patch.7a1b54cd79e3@nixpkgs.nixlore.dev>
In-Reply-To: <588905@nixpkgs.nixlore.dev>
References: <588905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588905/commits/7a1b54cd79e394ec47d5a83cb32803e68d5301c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-imap-mailstat-exporter/package.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
index 51562b7b6662..107a576680c4 100644
--- a/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-imap-mailstat-exporter/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "imap-mailstat-exporter";
-  version = "0.7.2";
+  version = "0.7.6";
 
   src = fetchFromGitHub {
     owner = "bt909";
     repo = "imap-mailstat-exporter";
     tag = "${version}";
-    hash = "sha256-Q+Q7Q9zjJlp83FQ65yqi8eWO02+VkCXlYFRA66yptiE=";
+    hash = "sha256-lJ0ceeCmk27LGmXVmkFvJ8fQlV51Nw6uZNJdXw+1BfU=";
   };
 
-  vendorHash = "sha256-9rxlXhlQ269E6xtreMrDphqscaZj+IrfsNmssF/C78U=";
+  vendorHash = "sha256-cppTGZvG/tq5nd5gZho9Oxfsits8PECuXmN1CFhquVg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
