From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Thu, 07 May 2026 18:12:50 +0000
Message-ID: <510073.rc3203737031@nixpkgs.nixlore.dev>
In-Reply-To: <510073.rc3198181708@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev> <510073.rc3198181708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#discussion_r3203737031
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -5,17 +5,18 @@
> [...]
>    version = "2.7.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "apache";
> -    repo = "buildstream-plugins";
> -    tag = version;
> +    repo = finalAttrs.pname;

Thanks, resolved.
