From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] vllm: unpin Python 3.13
Date: Sat, 10 Oct 2026 18:38:25 +0000
Message-ID: <572573.patch.0516f9990f55@nixpkgs.nixlore.dev>
In-Reply-To: <572573@nixpkgs.nixlore.dev>
References: <572573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572573/commits/0516f9990f55022f6fa473148962e93f5148c138
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.14 is supported upstream, builds, and works in some basic testing.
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
