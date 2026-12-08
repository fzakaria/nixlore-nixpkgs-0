From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: unpin Python 3.13
Date: Tue, 08 Dec 2026 12:51:45 +0000
Message-ID: <599229.patch.29abcdab4c80@nixpkgs.nixlore.dev>
In-Reply-To: <599229@nixpkgs.nixlore.dev>
References: <599229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599229/commits/29abcdab4c807b991e01ea6c95aa30e0051c9a6e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vl/vllm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vl/vllm/package.nix b/pkgs/by-name/vl/vllm/package.nix
index 8c0df0ff4473..a314606519aa 100644
--- a/pkgs/by-name/vl/vllm/package.nix
+++ b/pkgs/by-name/vl/vllm/package.nix
@@ -1 +1 @@
-{ python313Packages }: with python313Packages; toPythonApplication vllm
+{ python3Packages }: with python3Packages; toPythonApplication vllm
