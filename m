From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.check_ssl_cert: 2.103.6 -> 2.103.8
Date: Tue, 08 Dec 2026 10:13:08 +0000
Message-ID: <599154.patch.06c5c6f7726f@nixpkgs.nixlore.dev>
In-Reply-To: <599154@nixpkgs.nixlore.dev>
References: <599154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599154/commits/06c5c6f7726fcb08e88f0566e53f200c6d04c0b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/nagios-plugins/check_ssl_cert/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
index ab6aa8d28892..82de1c78b984 100644
--- a/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/check_ssl_cert/default.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "check_ssl_cert";
-  version = "2.103.6";
+  version = "2.103.8";
 
   src = fetchFromGitHub {
     owner = "matteocorti";
     repo = "check_ssl_cert";
     tag = "v${version}";
-    hash = "sha256-HMWnXpEKPxpBeg088cWNHn4uRE5GnNM1SjV7rouzVXQ=";
+    hash = "sha256-/9MCu7BvxNJEfnynDvhcfCQaGtw/wpQW+rOFaS2syWI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
