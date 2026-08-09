From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glci: init at 0.7.0
Date: Sun, 09 Aug 2026 16:20:09 +0000
Message-ID: <550828.rc3744433246@nixpkgs.nixlore.dev>
In-Reply-To: <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
References: <550828@nixpkgs.nixlore.dev> <550828.patch.9ab30317f45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550828#discussion_r3744433246
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glci/package.nix b/pkgs/by-name/gl/glci/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +            - yarn.lock
> +        - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
> +          changes:
> +            - yarn.lock
> +    EOF
> +  '';
> +
> +  preCheck = ''

A comment explaining what this for may be useful. It is not immeditately obvious to me
