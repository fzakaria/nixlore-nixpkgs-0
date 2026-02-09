From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actions-languageserver: init at 0.3.61
Date: Mon, 09 Feb 2026 18:06:59 +0000
Message-ID: <477307.rc2783890413@nixpkgs.nixlore.dev>
In-Reply-To: <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
References: <477307@nixpkgs.nixlore.dev> <477307.patch.0f480b202262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477307#discussion_r2783890413
X-GitHub-Login: ilkecan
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
> +    description = "Language server for GitHub Actions";

```suggestion
    description = "Language server for GitHub Actions";
    changelog = "https://github.com/actions/languageservices/releases/tag/release-v${finalAttrs.version}";

```
