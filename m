From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Sun, 08 Feb 2026 15:08:14 +0000
Message-ID: <488333.rc2779377906@nixpkgs.nixlore.dev>
In-Reply-To: <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2779377906
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "markitdown-mcp";
> +  version = "0.1.4";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "markitdown";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
I would use `tag` instead of rev `here`.
