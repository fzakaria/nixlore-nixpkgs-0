From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.confluent-kafka: enable __structuredAttrs
Date: Sun, 26 Jul 2026 06:21:54 +0000
Message-ID: <545857.patch.cd7ba4914a75@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857/commits/cd7ba4914a7549ff8df3aa32a735eac6e8ac635a
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confluent-kafka/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/confluent-kafka/default.nix b/pkgs/development/python-modules/confluent-kafka/default.nix
index 734f4fd5e374..638a9a95c122 100644
--- a/pkgs/development/python-modules/confluent-kafka/default.nix
+++ b/pkgs/development/python-modules/confluent-kafka/default.nix
@@ -38,6 +38,7 @@ buildPythonPackage (finalAttrs: {
   pname = "confluent-kafka";
   version = "2.15.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "confluentinc";
