From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansifilter: use GitLab src
Date: Thu, 04 Dec 2025 08:58:47 +0000
Message-ID: <467425.rc2588137373@nixpkgs.nixlore.dev>
In-Reply-To: <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev> <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425#discussion_r2588137373
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
> @@ -1,47 +1,46 @@
> [...]
> -    substituteInPlace makefile --replace 'gzip -9f' 'gzip -9nf'
> +    substituteInPlace makefile --replace-fail 'gzip -9f' 'gzip -9nf'
>    '';
>  
>    makeFlags = [
>      "PREFIX=${placeholder "out"}"
>      "conf_dir=/etc/ansifilter"
>    ];

Looks like you can generate completion with https://gitlab.com/saalen/ansifilter/-/blob/master/sh-completion/gen-completions though
