From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: 1.239.0 -> 1.242.0
Date: Fri, 31 Oct 2025 06:39:00 +0000
Message-ID: <451399.rc2480299602@nixpkgs.nixlore.dev>
In-Reply-To: <451399.patch.e7882d2f9494@nixpkgs.nixlore.dev>
References: <451399@nixpkgs.nixlore.dev> <451399.patch.e7882d2f9494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451399#discussion_r2480299602
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasm-tools/package.nix b/pkgs/by-name/wa/wasm-tools/package.nix
> @@ -6,26 +6,28 @@
> [...]
>      "--package"
>      "wasm-tools"
>    ];
>    cargoTestFlags = [
> -    "--all"
> +    "--workspace"
> +    "--exclude"
> +    "wit-dylib"

👍 

https://github.com/bytecodealliance/wasm-tools/commit/434da5e0c822f885f280c59b0e864e7733344ab2#diff-7829468e86c1cc5d5133195b5cb48e1ff6c75e3e9203777f6b2e379d9e4882b3R105
