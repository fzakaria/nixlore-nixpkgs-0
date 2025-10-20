From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/45] fetchDenoDeps: bump e2e test hashes
Date: Mon, 20 Oct 2025 16:53:24 +0000
Message-ID: <453904.patch.3e0c43a34d2c@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/3e0c43a34d2cb04349f21d2ee0390a2e53b2c109
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-deno-package/fetchDenoDeps-e2e-tests/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
index c98fff3aa90a..a4a6bdf0a107 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
@@ -8,17 +8,17 @@ in
     just-jsr-linux = fetchDenoDeps {
       name = "test-deno-fetch-${fetcherSrc}";
       denoLock = ./just-jsr/deno.lock;
-      hash = "sha256-e3PiKCDZo6b+4BsS087cvKwxpSDu2RD5fkhxOLt89uE=";
+      hash = "sha256-CV/2kYxYYA1g5/dwSKiC4h1F2+6seTItTLBYQoSt0og=";
     };
     with-https-linux = fetchDenoDeps {
       name = "test-deno-fetch-${fetcherSrc}";
       denoLock = ./with-https/deno.lock;
-      hash = "sha256-vhM+WIH28FA+W3wW496UZ+vxWkOK7c9Xlk9t8fMAXco=";
+      hash = "sha256-O3P2x8kkD92AdbuRIUNp+OJN54ymRhSS1Xscu8dWIGY=";
     };
     with-https-and-npm-linux = fetchDenoDeps {
       name = "test-deno-fetch-${fetcherSrc}";
       denoLock = ./with-https-and-npm/deno.lock;
-      hash = "sha256-AeGnHTQHIiK8DbITmUPMqRpfyrEplSYfgrgvXQqRCXg=";
+      hash = "sha256-TrYrURHG57nGLTSrTEqOGIkQXcpP81NDrIvGVtgwNv0=";
     };
   };
 }
