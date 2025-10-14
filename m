From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lctime: init at 0.0.26
Date: Tue, 14 Oct 2025 09:35:59 +0000
Message-ID: <437210.rc2428528331@nixpkgs.nixlore.dev>
In-Reply-To: <437210.rc2428486066@nixpkgs.nixlore.dev>
References: <437210@nixpkgs.nixlore.dev> <437210.rc2428486066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437210#discussion_r2428528331
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lctime/package.nix b/pkgs/by-name/lc/lctime/package.nix
> @@ -0,0 +1,105 @@
> +{
> +  lib,

It's already sorted in a logical order of first appearance (except `lib` and`stdenv`, which I think looks better that way):

```
lib -> stdenv -> builder -> source fetcher -> native deps -> runtime deps -> test deps -> update ...
```

I personally try to adopt this order in my packaging, but this sort of thing is subjective and doesn't have any official style, so I don't think we should waste time on discussing it.
