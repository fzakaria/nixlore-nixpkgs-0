From: "abysssol" <abysssol@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: fix inaccurate word in `package` description
Date: Thu, 04 Dec 2025 13:45:33 +0000
Message-ID: <467832.patch.4551ad4c1049@nixpkgs.nixlore.dev>
In-Reply-To: <467832@nixpkgs.nixlore.dev>
References: <467832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467832/commits/4551ad4c1049e672d340dec559b47580e3bdef1d
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was overlooked when copy/pasting from a related option.
---
 nixos/modules/services/misc/ollama.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 975421e05162..225ebd910ff7 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -50,7 +50,7 @@ in
           - `ollama`: default behavior; usually equivalent to `ollama-cpu`
             - if `nixpkgs.config.rocmSupport` is enabled, is equivalent to `ollama-rocm`
             - if `nixpkgs.config.cudaSupport` is enabled, is equivalent to `ollama-cuda`
-            - otherwise defaults to `false`
+            - otherwise defaults to `ollama-cpu`
           - `ollama-cpu`: disable GPU; only use CPU
           - `ollama-rocm`: supported by most modern AMD GPUs
             - may require overriding gpu type with `services.ollama.rocmOverrideGfx`
