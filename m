From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actions-languageserver: init at 0.3.61
Date: Wed, 07 Jan 2026 09:41:06 +0000
Message-ID: <477307.rc2667723157@nixpkgs.nixlore.dev>
In-Reply-To: <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev> <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307#discussion_r2667723157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actions-languageserver/package.nix b/pkgs/by-name/ac/actions-languageserver/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # Copy workspace packages to output to fix symlinks
> +  postInstall = ''
> +    cp -r expressions workflow-parser languageservice languageserver $out/lib/node_modules/actions-languageservices/
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/actions/languageservices";
> +    description = "A language server for GitHub Actions";

```suggestion
    description = "Language server for GitHub Actions";
```
