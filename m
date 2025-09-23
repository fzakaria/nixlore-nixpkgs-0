From: "UriZafrir" <UriZafrir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witsy: init at 2.14.0
Date: Tue, 23 Sep 2025 15:18:28 +0000
Message-ID: <445258.rc2372682994@nixpkgs.nixlore.dev>
In-Reply-To: <445258.rc2371271329@nixpkgs.nixlore.dev>
References: <445258@nixpkgs.nixlore.dev> <445258.rc2371271329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445258#discussion_r2372682994
X-GitHub-Login: UriZafrir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/witsy/package.nix b/pkgs/by-name/wi/witsy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +          .packages |= with_entries(select(.key | contains("@vue/test-utils") | not))
> +        else .
> +        end
> +      )
> +    ' package-lock.json > package-lock.json.tmp
> +    mv package-lock.json.tmp package-lock.json
> +
> +    # Remove @electron-forge/publisher-github to avoid network requests during build

will do after i figure out how to resolve the error going to github
