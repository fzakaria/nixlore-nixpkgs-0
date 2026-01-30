From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 13:28:51 +0000
Message-ID: <483099.rc2746290684@nixpkgs.nixlore.dev>
In-Reply-To: <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.patch.fbbca38ddee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2746290684
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,328 @@
> [...]
> +      "should render preview robustly after making dense calls to render and discard" \
> +      "should discard attachment pane preview after becoming invisible" \
> +    ; do
> +      sed -i "s|it(\"$test|it.skip(\"$test|" test/tests/*.js
> +    done
> +  '';
> +
> +  #preBuild = "app/scripts/check_requirements";

```suggestion
  #preBuild = ''
  #  ./app/scripts/check_requirements
  #'';
```
