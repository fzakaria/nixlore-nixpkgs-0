From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Tue, 14 Jul 2026 01:11:15 +0000
Message-ID: <541081.rc3575375418@nixpkgs.nixlore.dev>
In-Reply-To: <541081.patch.1075e7dc5563@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev> <541081.patch.1075e7dc5563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#discussion_r3575375418
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -5221,4 +5221,39 @@ runTests {
> [...]
> +      "null"
> +      "scopedImport"
> +      "storeDir"
> +      "storePath"
> +      "throw"
> +      "toPath"
> +      "traceVerbose"
> +      "true"

**REQUESTING REVIEW**

Which of them rightfully need to be excluded, and which of them are genuinely forgotten but SHOULD be implemented (and thus should be removed from that expected block)?

Should `getFlake`?
See how I have to use it for https://github.com/NixOS/nixos-search/blob/df9a6558e96a74a122fa05ff68c9be0b6d59717f/flake-info/assets/commands/flake_info.nix#L3-L4
