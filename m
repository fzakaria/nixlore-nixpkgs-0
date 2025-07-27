From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Sun, 27 Jul 2025 17:35:15 +0000
Message-ID: <428595.r3059628789@nixpkgs.nixlore.dev>
In-Reply-To: <428595@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#pullrequestreview-3059628789
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM once the date comment is added to the alias. Note that while darwin builds, it fails to start, but that has also been the case with 1.2.0 already:
```
Traceback (most recent call last):
  File "/nix/store/l3w507mlpbhgpgvraxfk75ycin1c1spx-webfont-bundler-1.3.0/bin/.webfontkitgenerator-wrapped", line 33, in <module>
    locale.bindtextdomain('webfontkitgenerator', localedir)
    ^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'locale' has no attribute 'bindtextdomain'
```

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
