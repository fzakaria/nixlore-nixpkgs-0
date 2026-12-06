From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixt: 2.9.4 -> 2.9.5
Date: Sun, 06 Dec 2026 09:27:18 +0000
Message-ID: <598201.c7455125307@nixpkgs.nixlore.dev>
In-Reply-To: <598201@nixpkgs.nixlore.dev>
References: <598201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598201#issuecomment-7455125307
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs this:
```
diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 41115ccb070e..1d9f0f5af3bc 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -81,6 +81,7 @@ in
 
       buildInputs = [
         nixComponents.nix-expr
+        nixComponents.nix-flake
         gtest
         boost
         nlohmann_json
```
because of https://github.com/nix-community/nixd/pull/937
