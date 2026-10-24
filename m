From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] huggingface-cli: init
Date: Sat, 24 Oct 2026 22:01:39 +0000
Message-ID: <578533.patch.134cf0c560ab@nixpkgs.nixlore.dev>
In-Reply-To: <578533@nixpkgs.nixlore.dev>
References: <578533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578533/commits/134cf0c560ab1603935be6005778ea881a490371
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/hu/huggingface-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 pkgs/by-name/hu/huggingface-cli/package.nix

diff --git a/pkgs/by-name/hu/huggingface-cli/package.nix b/pkgs/by-name/hu/huggingface-cli/package.nix
new file mode 100644
index 000000000000..21c204cb381d
--- /dev/null
+++ b/pkgs/by-name/hu/huggingface-cli/package.nix
@@ -0,0 +1,2 @@
+{ python3Packages }:
+python3Packages.toPythonApplication python3Packages.huggingface-hub
