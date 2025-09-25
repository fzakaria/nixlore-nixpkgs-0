From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 07:39:30 +0000
Message-ID: <445965.rc2378055111@nixpkgs.nixlore.dev>
In-Reply-To: <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.patch.58a1559ccd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2378055111
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irmago/package.nix b/pkgs/by-name/ir/irmago/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "irmago";
> +    tag = "v${version}";
> +    hash = "sha256-hHMwyPlPdPvznH8I4LmIv7S4jvzgleDuUPrBq+aeIHA=";
> +  };
> +
> +  vendorHash = "sha256-A9HGxrJjtFERKoKv6/mHuL5m5IX29xECt3Jlv5nry3k=";
> +
> +  subPackages = [ "." ];

the upstream suggests building `irma` subdir, not the root
```suggestion
  subPackages = [ "irma" ];
```
https://github.com/privacybydesign/irmago#using-go and .github/actions/build/action.yml
