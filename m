From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Mon, 27 Jul 2026 12:28:33 +0000
Message-ID: <541081.rc3657061653@nixpkgs.nixlore.dev>
In-Reply-To: <541081.rc3575375418@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev> <541081.rc3575375418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#discussion_r3657061653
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

@Atemu can you check this? ^
