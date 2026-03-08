From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vllm: pin to python 3.13
Date: Sun, 08 Mar 2026 21:35:38 +0000
Message-ID: <498040.patch.293b0b205eea@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040/commits/293b0b205eea70eaee8c988fd6b8ff72a593b91c
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tensorflow-bin in dependency graph does not support 3.14
---
 pkgs/by-name/vl/vllm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vl/vllm/package.nix b/pkgs/by-name/vl/vllm/package.nix
index a314606519aa..8c0df0ff4473 100644
--- a/pkgs/by-name/vl/vllm/package.nix
+++ b/pkgs/by-name/vl/vllm/package.nix
@@ -1 +1 @@
-{ python3Packages }: with python3Packages; toPythonApplication vllm
+{ python313Packages }: with python313Packages; toPythonApplication vllm
