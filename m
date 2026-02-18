From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Wed, 18 Feb 2026 08:08:39 +0000
Message-ID: <485482.rc2820899786@nixpkgs.nixlore.dev>
In-Reply-To: <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.patch.0a4ab3ac2934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2820899786
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    pname = "inventree-part-import";
> +    version = "1.9.1";
> +    pyproject = true;
> +
> +    src = fetchFromGitHub {
> +      owner = "30350n";
> +      repo = "inventree-part-import";
> +      rev = finalAttrs.version;

```suggestion
      tag = finalAttrs.version;
```
Use `tag` instead of `rev`. Do this for all your changes.
