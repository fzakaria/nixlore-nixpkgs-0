From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nrfutil: 8.1.1 -> 8.2.0
Date: Mon, 23 Feb 2026 14:24:16 +0000
Message-ID: <493341.patch.36200af26607@nixpkgs.nixlore.dev>
In-Reply-To: <493341@nixpkgs.nixlore.dev>
References: <493341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493341/commits/36200af2660741f62bb8b9e71079424bad21f6a7
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
Assisted-by: openai/gpt-5.6-sol-fast via OpenCode
---
 pkgs/by-name/nr/nrfutil/source.nix | 72 +++++++++++++++---------------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/source.nix b/pkgs/by-name/nr/nrfutil/source.nix
index 2f7b02404d54..0060e767a933 100644
--- a/pkgs/by-name/nr/nrfutil/source.nix
+++ b/pkgs/by-name/nr/nrfutil/source.nix
@@ -3,28 +3,28 @@
     triplet = "aarch64-apple-darwin";
     packages = {
       nrfutil = {
-        version = "8.1.1";
-        hash = "sha256-uUSviI9sPRA4geccGTEe89uBU4vnPSjP+3Y5RM1oieM=";
+        version = "8.2.0";
+        hash = "sha256-mU00xIFL2dp/0F4CMgqS4ScTf/SF4SyVs4FrETUhgLY=";
       };
       nrfutil-91 = {
         version = "0.5.0";
         hash = "sha256-eRYmwolAW/k0nggSDvbQhU3AfOdNlfs7pMDUQBYgWjQ=";
       };
       nrfutil-ble-sniffer = {
-        version = "0.16.2";
-        hash = "sha256-NRdEzjfBV5SSMxzc5LCaSSGTwp5Lyd8G7aI8OKTwlaA=";
+        version = "0.20.0";
+        hash = "sha256-4K8l9Oh0mp6Nee8taM3TsDrcZBxPhgCMf95Mm2FEzjE=";
       };
       nrfutil-completion = {
         version = "1.5.0";
         hash = "sha256-8+HJUSgmGIDPztlLM3BPLQROeurgKMxZ4iPtGQJtkUI=";
       };
       nrfutil-device = {
-        version = "2.15.1";
-        hash = "sha256-goLcorkaAYnHkUd5elLt0irLvDwnqFWUJR0nBkXGEFQ=";
+        version = "2.19.4";
+        hash = "sha256-ggU9VayYmZ3phyK70InMWxcquR4w9DCll0o93V7k0oc=";
       };
       nrfutil-mcu-manager = {
-        version = "0.8.0";
-        hash = "sha256-1mKoXw5i/++6aUexmLml+S/Qp5KbqO5GXuDbUFJcA+4=";
+        version = "0.10.2";
+        hash = "sha256-FgiIxR4c3qjlw9htX17xSqD/sM71iPE53yG1r9/6YY4=";
       };
       nrfutil-npm = {
         version = "0.3.1";
@@ -35,8 +35,8 @@
         hash = "sha256-TbGmQ8Nu/n4YmikQ8ND7aWCEjWvD53jZqIFcEknKQFo=";
       };
       nrfutil-sdk-manager = {
-        version = "1.8.0";
-        hash = "sha256-sHAwJmtoISbmJmSnl3Am+10/ulIRw5x4aVIFYpBy734=";
+        version = "1.15.0";
+        hash = "sha256-tXh/Z9IEqZt4g8tkdgPbZMGn2Ffzoa6ibD4AjWBY8hU=";
       };
       nrfutil-suit = {
         version = "0.9.0";
@@ -47,8 +47,8 @@
         hash = "sha256-lVdvEj5Z2O5QhtRkbOSnVVP5dzJE9S34tMVE1O32sO0=";
       };
       nrfutil-trace = {
-        version = "4.0.1";
-        hash = "sha256-gAqBw/EsLu1JMuq2IRVhYYfDRw8byldFY6MxNfs29Gc=";
+        version = "5.2.0";
+        hash = "sha256-dvf4YRAnkqBsnIkFFhv/FVp18wrjUkc8hMw4MuALUq8=";
       };
     };
   };
@@ -56,28 +56,28 @@
     triplet = "aarch64-unknown-linux-gnu";
     packages = {
       nrfutil = {
-        version = "8.1.1";
-        hash = "sha256-y7ywCr9Ze3Uz1JQh0hNg2BOPKW2yEftYDaD8WzHWSxY=";
+        version = "8.2.0";
+        hash = "sha256-4o+JK6Ditvjbr71k8kERZqRFIDVy8YcFgDZyKA3ToQ0=";
       };
       nrfutil-ble-sniffer = {
-        version = "0.16.2";
-        hash = "sha256-vCpSs9oUcqKPDKVoEtrqqY9Jy0AtbMwK8s398xvQ7Us=";
+        version = "0.20.0";
+        hash = "sha256-QB6KeJwafNNIeQP42IY9/tIXqdKxtXJ8owEmU6yKxTo=";
       };
       nrfutil-device = {
-        version = "2.15.1";
-        hash = "sha256-u8JlM7bxkR5x0fhTQRIkElpxot6jpKyL2SljFfoKj54=";
+        version = "2.19.4";
+        hash = "sha256-yMUroFG0VYrXtzsgUN3y2rh8MJaISmkwEHinaDCZHkI=";
       };
       nrfutil-mcu-manager = {
-        version = "0.8.0";
-        hash = "sha256-jLsLN/Ny5zL4MSaKS3cb2L4WBCKZHVLiR2RkPAL8JnY=";
+        version = "0.10.2";
+        hash = "sha256-65G/RPEbMvK1dZ5OFyab+x+1y2EuM6wx7stIfD3z2vM=";
       };
       nrfutil-sdk-manager = {
-        version = "1.8.0";
-        hash = "sha256-DsGuOQ6rzwit5oeG4ZLObCOaxMt8WB+YYnuXRYtqq4U=";
+        version = "1.15.0";
+        hash = "sha256-dTFiqFpZLOJ+Mhsx5z9Tzy+wP9tpyGBSCrb3mU7n1Rg=";
       };
       nrfutil-trace = {
-        version = "4.0.1";
-        hash = "sha256-IR4P1tK/0P3d96Wnwciq7b3TJurENF2pYKaHu2yZIPk=";
+        version = "5.2.0";
+        hash = "sha256-fqZF0ltseGYAfLqY7M9ejk3XrqXB5n3ULD6rg5T95XM=";
       };
     };
   };
@@ -85,28 +85,28 @@
     triplet = "x86_64-unknown-linux-gnu";
     packages = {
       nrfutil = {
-        version = "8.1.1";
-        hash = "sha256-asX1UbAE6X03lLC3l9e/9G2WgVRezfmRD6dyXJKb18Y=";
+        version = "8.2.0";
+        hash = "sha256-+r6EGY7+BFp83MnVEyZpwbwssWj2Hbk/ImGuT9mA5z8=";
       };
       nrfutil-91 = {
         version = "0.5.0";
         hash = "sha256-ACQ+csYVIoANKV+CyAAD+drXQSb7CVUdvDYe76LELqs=";
       };
       nrfutil-ble-sniffer = {
-        version = "0.16.2";
-        hash = "sha256-4TGbn0HdlER5k76Hc5rCSVvyx89VdLQ56fMiGgWUvrU=";
+        version = "0.20.0";
+        hash = "sha256-TbfUnGA/hychnRqnO+4KpPp+/ez5Vs28OSDO4Mh/Uv0=";
       };
       nrfutil-completion = {
         version = "1.5.0";
         hash = "sha256-KA5h9/hJA66nkAAW1Tui+m60E/Iv9wzVPdeQqIQWpxc=";
       };
       nrfutil-device = {
-        version = "2.15.1";
-        hash = "sha256-zH/QtM1vM6BIiZHPLM23TRt2LCRUdJvmYN9oveotsH0=";
+        version = "2.19.4";
+        hash = "sha256-1tnfQt7qCROqqGgx3yHViOvBKeb0cTxFiN3mg8h1wmE=";
       };
       nrfutil-mcu-manager = {
-        version = "0.8.0";
-        hash = "sha256-ItU3kys1HMd06srLTzPtRoAW1YxwOt39LqjIQPMvmaI=";
+        version = "0.10.2";
+        hash = "sha256-g+Jpp98OvKACIBoPk59fKBX0cULda5XzsWqgdPTLnRg=";
       };
       nrfutil-npm = {
         version = "0.3.1";
@@ -117,8 +117,8 @@
         hash = "sha256-hLQhTEa5F2lrFxppKmVrD5PnIA3JPcP/M/r9bYizHk8=";
       };
       nrfutil-sdk-manager = {
-        version = "1.8.0";
-        hash = "sha256-+Z1xfEdTAcvYj+hjsW0z/dHRoIzVGWXjD6lSqoQvOPg=";
+        version = "1.15.0";
+        hash = "sha256-qeegaIL1z7QlRyhbS/4szQXyw5587JHarea1gvKXwgY=";
       };
       nrfutil-suit = {
         version = "0.9.0";
@@ -129,8 +129,8 @@
         hash = "sha256-/bQx4yu1ybCO2TBd7MctxCANiYO5c1qCDYSjXm7hLcE=";
       };
       nrfutil-trace = {
-        version = "4.0.1";
-        hash = "sha256-YmsMQOD1vylaRwMWOhOA9xXePJR779P8im4Lcs7EcWk=";
+        version = "5.2.0";
+        hash = "sha256-3x7KH8Ou4eI9Vf1J588LtIEN7Xf0JT8Pj8CJDfGu89Q=";
       };
     };
   };
