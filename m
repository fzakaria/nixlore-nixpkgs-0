From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.24.0 -> 0.25.0
Date: Sun, 01 Nov 2026 14:05:58 +0000
Message-ID: <572901.c6559021105@nixpkgs.nixlore.dev>
In-Reply-To: <572901@nixpkgs.nixlore.dev>
References: <572901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572901#issuecomment-6559021105
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · df6a26f8104ce6b3cba64830a154b8217c94a13f → df6a26f8104ce6b3cba64830a154b8217c94a13f\*

Expand this for a reproducible command.
```sh
npb --base df6a26f8104ce6b3cba64830a154b8217c94a13f --head df6a26f8104ce6b3cba64830a154b8217c94a13f --patch /dev/stdin -p thrift -p python3Packages.twisted -p arrow-cpp -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
From 0a6d667715f430e9551ce40bec2b9e146c8e03fa Mon Sep 17 00:00:00 2001
From: "R. Ryantm" <ryantm-bot@ryantm.com>
Date: Sun, 11 Oct 2026 17:47:29 +0000
Subject: [PATCH] thrift: 0.24.0 -> 0.25.0

---
 pkgs/by-name/th/thrift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 14bd0ed0f1ed4..824090ba5e473 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -18,13 +18,13 @@

 stdenv.mkDerivation (finalAttrs: {
   pname = "thrift";
-  version = "0.24.0";
+  version = "0.25.0";

   src = fetchFromGitHub {
     owner = "apache";
     repo = "thrift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+o/2exHsunjQBGjXrNQ1pQ5TKV53++qCxIMeVyOh5QY=";
+    hash = "sha256-ZXGxpjqQq+qlxEDM4tWOF1hHGZsy3s/K0c2bIxMky10=";
   };

   postPatch = lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 15 packages
- `arrow-cpp.tests.pkg-config`
- `arrow-cpp`
- `python3Packages.twisted.tests.buildbot`
- `python3Packages.twisted.tests.cassandra-driver`
- `python3Packages.twisted.tests.klein`
- `python3Packages.twisted.tests.magic-wormhole`
- `python3Packages.twisted.tests.scrapy`
- `python3Packages.twisted.tests.thrift`
- `python3Packages.twisted.tests.treq`
- `python3Packages.twisted.tests.txaio`
- `python3Packages.twisted.tests.txamqp`
- `python3Packages.twisted.tests.txrequests`
- `python3Packages.twisted.tests.txtorcon`
- `python3Packages.twisted`
- `thrift`

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `python3Packages.twisted.tests.buildbot`

✅ → ✅ · 14 packages
- `arrow-cpp.tests.pkg-config`
- `arrow-cpp`
- `python3Packages.twisted.tests.cassandra-driver`
- `python3Packages.twisted.tests.klein`
- `python3Packages.twisted.tests.magic-wormhole`
- `python3Packages.twisted.tests.scrapy`
- `python3Packages.twisted.tests.thrift`
- `python3Packages.twisted.tests.treq`
- `python3Packages.twisted.tests.txaio`
- `python3Packages.twisted.tests.txamqp`
- `python3Packages.twisted.tests.txrequests`
- `python3Packages.twisted.tests.txtorcon`
- `python3Packages.twisted`
- `thrift`

### `aarch64-darwin`

❌ → ❌ · 1 package
- `python3Packages.twisted.tests.treq`

🚫 → 🚫 · 5 packages
- `arrow-cpp.tests.pkg-config`
- `arrow-cpp`
- `python3Packages.twisted.tests.cassandra-driver`
- `python3Packages.twisted.tests.klein`
- `python3Packages.twisted.tests.magic-wormhole`

✅ → ✅ · 8 packages
- `python3Packages.twisted.tests.scrapy`
- `python3Packages.twisted.tests.thrift`
- `python3Packages.twisted.tests.txaio`
- `python3Packages.twisted.tests.txamqp`
- `python3Packages.twisted.tests.txrequests`
- `python3Packages.twisted.tests.txtorcon`
- `python3Packages.twisted`
- `thrift`
