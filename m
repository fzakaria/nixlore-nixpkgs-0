From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-binary-encoding: 1.42.0 -> 1.42.1
Date: Tue, 24 Nov 2026 11:44:12 +0000
Message-ID: <592533.patch.9f1e092ac620@nixpkgs.nixlore.dev>
In-Reply-To: <592533@nixpkgs.nixlore.dev>
References: <592533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592533/commits/9f1e092ac6205d94b28e16e736bf800b9a0d5d85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-binary-encoding/deps.json   | 8 ++++----
 pkgs/by-name/si/simple-binary-encoding/package.nix | 4 ++--
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/simple-binary-encoding/deps.json b/pkgs/by-name/si/simple-binary-encoding/deps.json
index 5d0c4e2713b4..5b68181565f0 100644
--- a/pkgs/by-name/si/simple-binary-encoding/deps.json
+++ b/pkgs/by-name/si/simple-binary-encoding/deps.json
@@ -314,10 +314,10 @@
    "jar": "sha256-jzqSFqU3NnEyKT6su6nfBi6s6PixahhK9Z4uSDnUzUE=",
    "pom": "sha256-+IDp0dQAyZwYkvWWTl/JIN0d7wViI1m5sFjzK1tCaXU="
   },
-  "org/agrona#agrona/2.7.1": {
-   "jar": "sha256-90QhByYp35PzrFFIpMQbsWpp5ESg3cornwwykZB1v18=",
-   "module": "sha256-jiy3uL4L9Ic6WlB+jUKAC7KKSN9BJWRNoFYzWbKrZlY=",
-   "pom": "sha256-AiTpiOPvli5mgh7UDyzuTsSqrKraCzCCuEXJed7toVI="
+  "org/agrona#agrona/2.7.2": {
+   "jar": "sha256-6zKrWExr11dMn/FYgIQbPNoht+Wk/7e0bGl8QY1dCJ4=",
+   "module": "sha256-D+z+eoHt1WTWu6j7ge0/P7QRwedUfqTpSjMiTLqd2dM=",
+   "pom": "sha256-d7OcjIe2wSCh5D0KFXiU8gs99zFcP4GbUarSldIC69w="
   },
   "org/antlr#antlr4-master/4.13.2": {
    "pom": "sha256-Ct2gJmhYc/ZRNgF4v/xEbO7kgzCBc5466dbo8H6NkCo="
diff --git a/pkgs/by-name/si/simple-binary-encoding/package.nix b/pkgs/by-name/si/simple-binary-encoding/package.nix
index a7c82520942b..e0b45e92a2c1 100644
--- a/pkgs/by-name/si/simple-binary-encoding/package.nix
+++ b/pkgs/by-name/si/simple-binary-encoding/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "simple-binary-encoding";
-  version = "1.42.0";
+  version = "1.42.1";
 
   src = fetchFromGitHub {
     owner = "aeron-io";
     repo = "simple-binary-encoding";
     tag = finalAttrs.version;
-    hash = "sha256-vWMZ1wElDvB+rvDYwqJUp1VSHlC9YvlC9tT1ffGfRY4=";
+    hash = "sha256-keugtaDoOsE8tiZNveFFeuFDJERTD78stVIIiGsrBC8=";
   };
 
   nativeBuildInputs = [
