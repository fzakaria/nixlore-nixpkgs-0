From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixpkgs-manual: document the pinned development scope
Date: Fri, 04 Dec 2026 12:55:02 +0000
Message-ID: <597489.patch.fdec30f42497@nixpkgs.nixlore.dev>
In-Reply-To: <597489@nixpkgs.nixlore.dev>
References: <597489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597489/commits/fdec30f42497e04e513fad0cd30c71fda62d8e95
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/README.md b/doc/README.md
index 3e6a9657ed50..ce3010f47c6f 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -41,6 +41,12 @@ If the `nixos-render-docs` source-code changes, `devmode` must be restarted.
 To build the documentation, run `nix-build doc`.
 A successful build is stored in `./result/share/doc/nixpkgs/manual.html`.
 
+### Pinned scope
+
+The `nixpkgs-manual` top-level attribute is—as most packages are—built in the scope of the current workdir.
+The `default.nix` and `shell.nix` in this directory use a different scope.
+For convenience, they use a checkout for which the public cache is populated.
+
 ### Testing redirects
 
 Once you have a successful build, you can open the aforementioned path in a browser along with the anchor, and observe the redirection.
