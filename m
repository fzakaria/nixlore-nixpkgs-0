From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perlPackages.NetMQTTSimple: 1.28 -> 1.33
Date: Mon, 07 Dec 2026 18:15:51 +0000
Message-ID: <598862.patch.ee29ab4541e3@nixpkgs.nixlore.dev>
In-Reply-To: <598862@nixpkgs.nixlore.dev>
References: <598862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598862/commits/ee29ab4541e3e14b27d313f7cdb5bc880be1e451
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 585706ed62b4..b83421e06cb9 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26280,10 +26280,10 @@ with self;
 
   NetMQTTSimple = buildPerlPackage {
     pname = "Net-MQTT-Simple";
-    version = "1.28";
+    version = "1.33";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JU/JUERD/Net-MQTT-Simple-1.28.tar.gz";
-      hash = "sha256-Sp6hB+a8IuJrUzZ4oKPMbEI7N4TsP8ROjjM5t8Vr7gM=";
+      url = "mirror://cpan/authors/id/J/JU/JUERD/Net-MQTT-Simple-1.33.tar.gz";
+      hash = "sha256-WFOcHCeU0lhyZS14omyf0mtie9rRuRNKFZhpwbKCKqc=";
     };
     propagatedBuildInputs = [
       IOSocketSSL
