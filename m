From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semble: init at 0.3.3
Date: Sun, 05 Jul 2026 17:18:23 +0000
Message-ID: <530834.rc3525291451@nixpkgs.nixlore.dev>
In-Reply-To: <530834.patch.4c90fb4fd16f@nixpkgs.nixlore.dev>
References: <530834@nixpkgs.nixlore.dev> <530834.patch.4c90fb4fd16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530834#discussion_r3525291451
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bm25s/default.nix b/pkgs/development/python-modules/bm25s/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0.3.9";
> +  pyproject = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xhluca";
> +    repo = "bm25s";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
