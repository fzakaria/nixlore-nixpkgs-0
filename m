From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gradio: update the vulnerability message
Date: Wed, 18 Mar 2026 00:44:12 +0000
Message-ID: <500876.patch.260c54597228@nixpkgs.nixlore.dev>
In-Reply-To: <500876@nixpkgs.nixlore.dev>
References: <500876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500876/commits/260c54597228cdce329e517827300b6f69b47869
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index cdb1b71c2b3b..a3eb801faa85 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -380,7 +380,7 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pbsds ];
     knownVulnerabilities = [
-      "gradio v5 is unmaintained, upgrade to v6 on nixos-unstable"
+      "gradio v5 is unmaintained, upgrade to v6 on nixos-unstable or on nixos-26.05"
       "CVE-2026-27167" # https://github.com/NixOS/nixpkgs/issues/496131
       "CVE-2026-28416" # https://github.com/NixOS/nixpkgs/issues/496130
       "CVE-2026-28415" # https://github.com/NixOS/nixpkgs/issues/496125
