From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hns: set meta.mainProgram
Date: Fri, 02 Oct 2026 20:40:13 +0000
Message-ID: <569573.patch.4c6234ce6ec0@nixpkgs.nixlore.dev>
In-Reply-To: <569573@nixpkgs.nixlore.dev>
References: <569573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569573/commits/4c6234ce6ec0a19e51a0991739bb29bbb97cf65a
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hn/hns/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hn/hns/package.nix b/pkgs/by-name/hn/hns/package.nix
index 4b5450a45183..24ed415dba25 100644
--- a/pkgs/by-name/hn/hns/package.nix
+++ b/pkgs/by-name/hn/hns/package.nix
@@ -38,6 +38,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Speech-to-text CLI to transcribe voice from microphone directly to clipboard";
     homepage = "https://hns-cli.dev";
     license = lib.licenses.mit;
+    mainProgram = "hns";
     maintainers = with lib.maintainers; [
       afh
       dwt
