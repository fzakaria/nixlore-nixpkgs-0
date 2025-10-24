From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaleido: add itself as a dependency on its test
Date: Fri, 24 Oct 2025 21:00:49 +0000
Message-ID: <455365.patch.4599ccf46c7c@nixpkgs.nixlore.dev>
In-Reply-To: <455365@nixpkgs.nixlore.dev>
References: <455365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455365/commits/4599ccf46c7cda1ad30596a7035417860b20fd69
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaleido/tests.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/kaleido/tests.nix b/pkgs/development/python-modules/kaleido/tests.nix
index e09f4947a563..1b68b2a68ee9 100644
--- a/pkgs/development/python-modules/kaleido/tests.nix
+++ b/pkgs/development/python-modules/kaleido/tests.nix
@@ -11,5 +11,6 @@ runCommand "${kaleido.pname}-tests" {
     python
     plotly
     pandas
+    kaleido
   ];
 } "python3 ${./tests.py}"
