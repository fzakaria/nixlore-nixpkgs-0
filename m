From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Sun, 23 Nov 2025 02:55:46 +0000
Message-ID: <463358.rc2553719100@nixpkgs.nixlore.dev>
In-Reply-To: <463358.rc2553174682@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev> <463358.rc2553174682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#discussion_r2553719100
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix

Is [this](https://github.com/abysssol/nixpkgs/blob/09e0fa6f2be2441ab08775bdbed21b9f150229c3/nixos/modules/services/misc/ollama.nix#L157-L163) what you meant? Do you find that to be clear, or do you have further suggestions?

``` diff
 loadModels = lib.mkOption {
   type = types.listOf types.str;
   default = [ ];
+  example = [
+    "dolphin3"
+    "gemma3"
+    "gemma3:27b"
+    "deepseek-r1:latest"
+    "deepseek-r1:1.5b"
+  ];
```
