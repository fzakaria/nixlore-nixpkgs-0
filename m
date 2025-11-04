From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 04 Nov 2025 19:30:17 +0000
Message-ID: <458502.rc2491818775@nixpkgs.nixlore.dev>
In-Reply-To: <458502.patch.115098a4621a@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.patch.115098a4621a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2491818775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1467,6 +1467,73 @@ rec {
> [...]
> +    ```
> +
> +    :::
> +  */
> +  escapePythonBytes =
> +    s:
> +    let
> +      byteToHexTable = import ./byte-to-hex-table lib;

This doesn't require 256 files: https://github.com/NixOS/nixpkgs/compare/master...Mic92:nixpkgs:add-lib.strings.escapePythonBytes?expand=1
