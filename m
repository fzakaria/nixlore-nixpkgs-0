From: "Kyle Manna" <kyle@kylemanna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ouster-cli: Init at 1.0.1
Date: Thu, 05 Nov 2026 08:40:16 +0000
Message-ID: <583516.patch.f93c8f934df6@nixpkgs.nixlore.dev>
In-Reply-To: <583516@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516/commits/f93c8f934df6a2d5e8817069191c666e970f00ba
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Expose the Python SDK's ouster-cli entry point as an application with
  its dependencies, version check and updater.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ou/ouster-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ou/ouster-cli/package.nix

diff --git a/pkgs/by-name/ou/ouster-cli/package.nix b/pkgs/by-name/ou/ouster-cli/package.nix
new file mode 100644
index 000000000000..bc2dce4b6a94
--- /dev/null
+++ b/pkgs/by-name/ou/ouster-cli/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.ouster-sdk
