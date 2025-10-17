From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dl-librescore: 0.35.29 -> 0.35.32
Date: Fri, 17 Oct 2025 15:36:23 +0000
Message-ID: <452860.rc2440413400@nixpkgs.nixlore.dev>
In-Reply-To: <452860.patch.15f7c3738e01@nixpkgs.nixlore.dev>
References: <452860@nixpkgs.nixlore.dev> <452860.patch.15f7c3738e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452860#discussion_r2440413400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
> @@ -9,22 +9,21 @@
> [...]
> -    hash = "sha256-DwDlGTFdqAAsEWrhnieuaeYQ0N8COB/7b49xPJackJQ=";
> +    hash = "sha256-qFAJlcyvH0lShaZKIAJkXqrY0DRaUvr8V9Ipch1A3kw=";
>    };
>  
>    npmDepsHash = "sha256-5Uc83VdqMwQaTSmzwpBh7x4IKoVPd9MYDXkDvR1fz6Q=";
>  
>    # see https://github.com/LibreScore/dl-librescore/pull/32
> -  # TODO can be removed with next update

Rather than remove this comment we should open an upstream PR that updates this line:
https://github.com/LibreScore/dl-librescore/blob/ff94de517b49435e393e8b5414270c2ad3a51f89/package-lock.json#L3158
