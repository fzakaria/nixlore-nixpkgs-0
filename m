From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/youtube-transcript-api/default.nix
Date: Sun, 03 Aug 2025 22:50:06 +0000
Message-ID: <430785.patch.47793475149c@nixpkgs.nixlore.dev>
In-Reply-To: <430785@nixpkgs.nixlore.dev>
References: <430785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430785/commits/47793475149cae8c489eae586037d4abe76d900e
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/youtube-transcript-api/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/youtube-transcript-api/default.nix b/pkgs/development/python-modules/youtube-transcript-api/default.nix
index e9ac7b93a633..505be0ac17ef 100644
--- a/pkgs/development/python-modules/youtube-transcript-api/default.nix
+++ b/pkgs/development/python-modules/youtube-transcript-api/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
+    # fail with various assertions around numbers
     "test_fetch__create_consent_cookie_if_needed"
     "test_fetch__with_generic_proxy_reraise_when_blocked"
     "test_fetch__with_proxy_retry_when_blocked"
