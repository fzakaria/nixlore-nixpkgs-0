From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Sat, 14 Nov 2026 21:48:51 +0000
Message-ID: <588358.c6884714744@nixpkgs.nixlore.dev>
In-Reply-To: <588358@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358#issuecomment-6884714744
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `treefmt` check is failing with:

```
pkgs/by-name/pr/prometheus-alertmanager/registry.dat:
        644: trailing whitespace
        813: trailing whitespace
pkgs/development/compilers/elm/registry.dat:
        644: trailing whitespace
        813: trailing whitespace
```

I don't understand why though; we already have [an entry for `registry.dat` in the root `.editorconfig`](https://github.com/NixOS/nixpkgs/blob/master/.editorconfig#L91).
