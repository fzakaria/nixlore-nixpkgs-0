From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Sat, 11 Apr 2026 17:35:48 +0000
Message-ID: <428742.rc3068344347@nixpkgs.nixlore.dev>
In-Reply-To: <428742.rc3066742105@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.rc3066742105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r3068344347
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -1,108 +1,200 @@
> [...]
> +    chmod -R u+w electron-dist
> +
> +    pushd electron-dist
> +    zip -0Xqr ../electron.zip .
> +    popd
> +
> +    rm -r electron-dist
> +

Good to know! You seem to know a lot more than I do about the weirdness of packaging electron apps in nixpkgs 😅  Thanks for the review
