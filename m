From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nordvpn: 5.4.1 -> 6.0.1
Date: Fri, 23 Oct 2026 07:12:29 +0000
Message-ID: <577673.rc4357050278@nixpkgs.nixlore.dev>
In-Reply-To: <577673.rc4356895905@nixpkgs.nixlore.dev>
References: <577673@nixpkgs.nixlore.dev> <577673.rc4356895905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577673#discussion_r4357050278
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
> @@ -4,10 +4,9 @@
>    src,
>    version,
>  
> -  buildGoModule,
> +  buildGo127Module, # 6.0.1's go.mod requires go >= 1.26.10

Thanks.
