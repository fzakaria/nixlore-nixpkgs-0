From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: add option to prebuild and bundle parsers
Date: Sat, 29 Aug 2026 19:43:17 +0000
Message-ID: <518336.rc3887494789@nixpkgs.nixlore.dev>
In-Reply-To: <518336.patch.bfc83d54d11c@nixpkgs.nixlore.dev>
References: <518336@nixpkgs.nixlore.dev> <518336.patch.bfc83d54d11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518336#discussion_r3887494789
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter/parsers.json b/pkgs/by-name/ka/kak-tree-sitter/parsers.json
> @@ -0,0 +1,641 @@
> [...]
> +    "git-commit": {
> +      "url": "https://github.com/the-mikedavis/tree-sitter-git-commit",
> +      "pin": "6f193a66e9aa872760823dff020960c6cedc37b3",
> +      "hash": "sha256-KEbfZg8/Fn0BFLAf2rsLuScJGBk4K5ErclTvMFWESkc="
> +    },
> +    "glsl": {
> +      "url": "http://github.com/tree-sitter-grammars/tree-sitter-glsl",
> +      "pin": "88408ffc5e27abcffced7010fc77396ae3636d7e",

Download seems to hang for http://github.com/tree-sitter-grammars/tree-sitter-glsl, it then tries `https://` after about 120s
