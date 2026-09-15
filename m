From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 21:11:18 +0000
Message-ID: <563253.rc4020253800@nixpkgs.nixlore.dev>
In-Reply-To: <563253.rc4020025772@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.rc4020025772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4020253800
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    openssl
> +    pps-tools
> +  ]
> +  ++ lib.optionals withSeccomp [ libseccomp ];
> +
> +  wafConfigureFlags = [
> +    "--pyshebang=${python3.interpreter}"
> +    "--refclock=${if withRefclocks == null then "all" else withRefclocks}"

Hi,

Have simplify.

Best Regards
