From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hci: 0.3.8 -> 0.3.9
Date: Wed, 14 Oct 2026 08:09:40 +0000
Message-ID: <573928.patch.6f81cd3696f9@nixpkgs.nixlore.dev>
In-Reply-To: <573928@nixpkgs.nixlore.dev>
References: <573928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573928/commits/6f81cd3696f9ea42e6bba006e4120cbc6cdb6b6a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../replacements-by-name/hercules-ci-cli.nix  | 132 ++++++++++++++++++
 1 file changed, 132 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix

diff --git a/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix
new file mode 100644
index 000000000000..3c93fcf8d9b5
--- /dev/null
+++ b/pkgs/development/haskell-modules/replacements-by-name/hercules-ci-cli.nix
@@ -0,0 +1,132 @@
+{
+  mkDerivation,
+  aeson,
+  aeson-pretty,
+  async,
+  atomic-write,
+  attoparsec,
+  base,
+  bytestring,
+  conduit,
+  containers,
+  data-has,
+  directory,
+  exceptions,
+  filepath,
+  hercules-ci-agent,
+  hercules-ci-api,
+  hercules-ci-api-agent,
+  hercules-ci-api-core,
+  hercules-ci-cnix-expr,
+  hercules-ci-cnix-store,
+  hercules-ci-optparse-applicative,
+  hostname,
+  hspec,
+  http-client,
+  http-client-tls,
+  http-types,
+  inline-c-cpp,
+  katip,
+  lens,
+  lens-aeson,
+  lib,
+  lifted-base,
+  monad-control,
+  network-uri,
+  process,
+  protolude,
+  QuickCheck,
+  retry,
+  rio,
+  safe-exceptions,
+  servant,
+  servant-auth-client,
+  servant-client,
+  servant-client-core,
+  servant-conduit,
+  temporary,
+  text,
+  tls,
+  transformers,
+  transformers-base,
+  unix,
+  unliftio,
+  unliftio-core,
+  unordered-containers,
+  uuid,
+}:
+mkDerivation {
+  pname = "hercules-ci-cli";
+  version = "0.3.10";
+  sha256 = "6deb56d7b0293bdc8543be3ebc3311900a7ad930fdee4288c036ac6cd5f00506";
+  isLibrary = true;
+  isExecutable = true;
+  libraryHaskellDepends = [
+    aeson
+    aeson-pretty
+    async
+    atomic-write
+    attoparsec
+    base
+    bytestring
+    conduit
+    containers
+    data-has
+    directory
+    exceptions
+    filepath
+    hercules-ci-agent
+    hercules-ci-api
+    hercules-ci-api-agent
+    hercules-ci-api-core
+    hercules-ci-cnix-expr
+    hercules-ci-cnix-store
+    hercules-ci-optparse-applicative
+    hostname
+    http-client
+    http-client-tls
+    http-types
+    inline-c-cpp
+    katip
+    lens
+    lens-aeson
+    lifted-base
+    monad-control
+    network-uri
+    process
+    protolude
+    retry
+    rio
+    safe-exceptions
+    servant
+    servant-auth-client
+    servant-client
+    servant-client-core
+    servant-conduit
+    temporary
+    text
+    tls
+    transformers
+    transformers-base
+    unix
+    unliftio
+    unliftio-core
+    unordered-containers
+    uuid
+  ];
+  executableHaskellDepends = [ base ];
+  testHaskellDepends = [
+    aeson
+    base
+    bytestring
+    containers
+    hspec
+    protolude
+    QuickCheck
+    unordered-containers
+  ];
+  homepage = "https://docs.hercules-ci.com";
+  description = "The hci command for working with Hercules CI";
+  license = lib.licenses.asl20;
+  mainProgram = "hci";
+}
