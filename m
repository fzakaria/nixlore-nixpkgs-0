From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ISSUE_TEMPLATE: add the package request stub
Date: Fri, 29 Aug 2025 19:23:08 +0000
Message-ID: <438355.patch.d21a0c543db8@nixpkgs.nixlore.dev>
In-Reply-To: <438355@nixpkgs.nixlore.dev>
References: <438355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438355/commits/d21a0c543db8d69ed174a2aa9a28ccb7beec639e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't an issue template; it's a stub that will be auto-closed by CI
and is meant to discourage future package requests, and encourage more
pull requests.

See the full discussion on https://github.com/NixOS/nixpkgs/issues/425040.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit f2bb8a4dfbce5dabf96720b61dbd419b3378fcf9)
---
 .github/ISSUE_TEMPLATE/10_package_request.yml | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 .github/ISSUE_TEMPLATE/10_package_request.yml

diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
new file mode 100644
index 000000000000..3f5fb06691b6
--- /dev/null
+++ b/.github/ISSUE_TEMPLATE/10_package_request.yml
@@ -0,0 +1,41 @@
+name: "Request: Nix Package"
+description: "Package requests are no longer accepted. Please open a Pull Request with your desired package instead."
+title: "Package Request"
+labels: ["0.kind: packaging request", "4.workflow: auto-close"]
+body:
+  - type: "markdown"
+    attributes:
+      value: |
+        <p align="center">
+          <a href="https://nixos.org">
+            <picture>
+              <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos.svg">
+              <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos-white.svg">
+              <img src="https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos.svg" width="400px" alt="NixOS logo">
+            </picture>
+          </a>
+        </p>
+
+        Thank you for your interest in packaging new software in Nixpkgs.
+        Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer accepting package requests** via Issues.
+
+        As a [volunteer community][community], we are always open to new contributors.
+        If you wish to see this package in Nixpkgs, **we encourage you to [contribute] it yourself, via a Pull Request**.
+        Anyone can [become a package maintainer][maintainers]!
+        You can find language-specific packaging information in the [Nixpkgs Manual][nixpkgs].
+        Should you need any help, please reach out to the community on [Matrix] or [Discourse].
+
+        [community]: https://nixos.org/community
+        [contribute]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package
+        [maintainers]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
+        [nixpkgs]: https://nixos.org/manual/nixpkgs/unstable/
+        [Matrix]: https://matrix.to/#/#dev:nixos.org
+        [Discourse]: https://discourse.nixos.org/c/dev/14
+
+        ---
+  - type: "checkboxes"
+    id: "ignored"
+    attributes:
+      label: "Issues for new package requests are not accepted. Please open a Pull Request instead."
+      options:
+        - label: "I didn't read any of that."
