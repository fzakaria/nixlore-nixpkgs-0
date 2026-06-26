From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fuzzywuzzy: migrate to pyproject, enable __structuredAttrs, use finalAttrs, enable tests
Date: Fri, 26 Jun 2026 22:14:12 +0000
Message-ID: <535254.rc3484374265@nixpkgs.nixlore.dev>
In-Reply-To: <535254.patch.87ce5e1f34d2@nixpkgs.nixlore.dev>
References: <535254@nixpkgs.nixlore.dev> <535254.patch.87ce5e1f34d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535254#discussion_r3484374265
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
> @@ -2,27 +2,36 @@
> [...]
> +
> +  __structuredAttrs = true;
>  
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) version;
> +    pname = "fuzzywuzzy";
>      sha256 = "1s00zn75y2dkxgnbw8kl8dw4p1mc77cv78fwfa4yb0274s96w0a5";

(same hash converted to sri)
```suggestion
    hash = "sha256-RQFukiZHgOWJctyhs9k5rIZLeEN0Ir7s67MJX479AOg=";
```
