From: "imcvampire" <anhnq0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 9router: init at 0.5.75
Date: Tue, 05 May 2026 11:46:20 +0000
Message-ID: <516830.patch.b1413adfd038@nixpkgs.nixlore.dev>
In-Reply-To: <516830@nixpkgs.nixlore.dev>
References: <516830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516830/commits/b1413adfd038f463aed758d3e0064ee001f6e639
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package-lock.json | 112 +++++++++++++++++++++
 pkgs/by-name/_9/_9router/package.nix       |  53 ++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 pkgs/by-name/_9/_9router/package-lock.json
 create mode 100644 pkgs/by-name/_9/_9router/package.nix

diff --git a/pkgs/by-name/_9/_9router/package-lock.json b/pkgs/by-name/_9/_9router/package-lock.json
new file mode 100644
index 000000000000..38a1a878cfb5
--- /dev/null
+++ b/pkgs/by-name/_9/_9router/package-lock.json
@@ -0,0 +1,112 @@
+{
+  "name": "9router",
+  "version": "0.5.75",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "9router",
+      "version": "0.5.75",
+      "hasInstallScript": true,
+      "license": "MIT",
+      "dependencies": {
+        "enquirer": "^2.4.1",
+        "node-forge": "^1.3.3",
+        "node-machine-id": "^1.1.12",
+        "react": "19.2.1",
+        "react-dom": "19.2.1"
+      },
+      "bin": {
+        "9router": "cli.js"
+      },
+      "engines": {
+        "node": ">=18.0.0"
+      }
+    },
+    "node_modules/ansi-colors": {
+      "version": "4.1.3",
+      "resolved": "https://registry.npmjs.org/ansi-colors/-/ansi-colors-4.1.3.tgz",
+      "integrity": "sha512-/6w/C21Pm1A7aZitlI5Ni/2J6FFQN8i1Cvz3kHABAAbw93v/NlvKdVOqz7CCWz/3iv/JplRSEEZ83XION15ovw==",
+      "license": "MIT",
+      "engines": {
+        "node": ">=6"
+      }
+    },
+    "node_modules/ansi-regex": {
+      "version": "5.0.1",
+      "resolved": "https://registry.npmjs.org/ansi-regex/-/ansi-regex-5.0.1.tgz",
+      "integrity": "sha512-quJQXlTSUGL2LH9SUXo8VwsY4soanhgo6LNSm84E1LBcE8s3O0wpdiRzyR9z/ZZJMlMWv37qOOb9pdJlMUEKFQ==",
+      "license": "MIT",
+      "engines": {
+        "node": ">=8"
+      }
+    },
+    "node_modules/enquirer": {
+      "version": "2.4.1",
+      "resolved": "https://registry.npmjs.org/enquirer/-/enquirer-2.4.1.tgz",
+      "integrity": "sha512-rRqJg/6gd538VHvR3PSrdRBb/1Vy2YfzHqzvbhGIQpDRKIa4FgV/54b5Q1xYSxOOwKvjXweS26E0Q+nAMwp2pQ==",
+      "license": "MIT",
+      "dependencies": {
+        "ansi-colors": "^4.1.1",
+        "strip-ansi": "^6.0.1"
+      },
+      "engines": {
+        "node": ">=8.6"
+      }
+    },
+    "node_modules/node-forge": {
+      "version": "1.4.0",
+      "resolved": "https://registry.npmjs.org/node-forge/-/node-forge-1.4.0.tgz",
+      "integrity": "sha512-LarFH0+6VfriEhqMMcLX2F7SwSXeWwnEAJEsYm5QKWchiVYVvJyV9v7UDvUv+w5HO23ZpQTXDv/GxdDdMyOuoQ==",
+      "license": "(BSD-3-Clause OR GPL-2.0)",
+      "engines": {
+        "node": ">= 6.13.0"
+      }
+    },
+    "node_modules/node-machine-id": {
+      "version": "1.1.12",
+      "resolved": "https://registry.npmjs.org/node-machine-id/-/node-machine-id-1.1.12.tgz",
+      "integrity": "sha512-QNABxbrPa3qEIfrE6GOJ7BYIuignnJw7iQ2YPbc3Nla1HzRJjXzZOiikfF8m7eAMfichLt3M4VgLOetqgDmgGQ==",
+      "license": "MIT"
+    },
+    "node_modules/react": {
+      "version": "19.2.1",
+      "resolved": "https://registry.npmjs.org/react/-/react-19.2.1.tgz",
+      "integrity": "sha512-DGrYcCWK7tvYMnWh79yrPHt+vdx9tY+1gPZa7nJQtO/p8bLTDaHp4dzwEhQB7pZ4Xe3ok4XKuEPrVuc+wlpkmw==",
+      "license": "MIT",
+      "engines": {
+        "node": ">=0.10.0"
+      }
+    },
+    "node_modules/react-dom": {
+      "version": "19.2.1",
+      "resolved": "https://registry.npmjs.org/react-dom/-/react-dom-19.2.1.tgz",
+      "integrity": "sha512-ibrK8llX2a4eOskq1mXKu/TGZj9qzomO+sNfO98M6d9zIPOEhlBkMkBUBLd1vgS0gQsLDBzA+8jJBVXDnfHmJg==",
+      "license": "MIT",
+      "dependencies": {
+        "scheduler": "^0.27.0"
+      },
+      "peerDependencies": {
+        "react": "^19.2.1"
+      }
+    },
+    "node_modules/scheduler": {
+      "version": "0.27.0",
+      "resolved": "https://registry.npmjs.org/scheduler/-/scheduler-0.27.0.tgz",
+      "integrity": "sha512-eNv+WrVbKu1f3vbYJT/xtiF5syA5HPIMtf9IgY/nKg0sWqzAUEvqY/xm7OcZc/qafLx/iO9FgOmeSAp4v5ti/Q==",
+      "license": "MIT"
+    },
+    "node_modules/strip-ansi": {
+      "version": "6.0.1",
+      "resolved": "https://registry.npmjs.org/strip-ansi/-/strip-ansi-6.0.1.tgz",
+      "integrity": "sha512-Y38VPSHcqkFrCpFnQ9vuSXmquuv5oXOKpGeT6aGrr3o3Gc9AlVa6JBfUSOCnbxGGZF+/0ooI7KrPuUSztUdU5A==",
+      "license": "MIT",
+      "dependencies": {
+        "ansi-regex": "^5.0.1"
+      },
+      "engines": {
+        "node": ">=8"
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
new file mode 100644
index 000000000000..62363ae8582d
--- /dev/null
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchzip,
+  nix-update-script,
+  nodejs,
+}:
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "9router";
+  version = "0.5.75";
+
+  src = fetchzip {
+    url = "https://registry.npmjs.org/9router/-/9router-${finalAttrs.version}.tgz";
+    hash = "sha256-4G6DXod9H6FOJ6MSWm//p4lpjT4032/7YfpsqrvdT9A=";
+  };
+
+  npmDepsHash = "sha256-L1FsPonQR0CkezH6A3fQdIUwb5Tzd269CFO6NhhXbGQ=";
+
+  postPatch = ''
+    # devDependencies only drive the upstream bundling step, which the tarball
+    # has already run, and would pull in esbuild binaries for every platform.
+    ${lib.getExe' nodejs "node"} --eval '
+      const pkg = require("./package.json");
+      delete pkg.devDependencies;
+      require("fs").writeFileSync("package.json", JSON.stringify(pkg, null, 2));
+    '
+
+    # npm tarball doesn't ship a lock file; vendor a generated one.
+    cp ${./package-lock.json} package-lock.json
+  '';
+
+  # The tarball ships a prebuilt Next.js standalone bundle under app/.
+  dontNpmBuild = true;
+
+  # Skip the bundled postinstall hook, which downloads better-sqlite3, sql.js
+  # and systray2 into $HOME and so requires network access.
+  npmFlags = [ "--ignore-scripts" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local AI gateway routing requests across multiple AI providers";
+    homepage = "https://github.com/decolua/9router";
+    downloadPage = "https://www.npmjs.com/package/9router";
+    changelog = "https://github.com/decolua/9router/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ imcvampire ];
+    mainProgram = "9router";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
