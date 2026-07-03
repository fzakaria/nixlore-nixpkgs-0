From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isbntools: init at 4.3.29
Date: Fri, 03 Jul 2026 15:48:59 +0000
Message-ID: <511790.c4877793263@nixpkgs.nixlore.dev>
In-Reply-To: <511790@nixpkgs.nixlore.dev>
References: <511790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511790#issuecomment-4877793263
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying it locally always prints a warning about deprecated pkg_resources in all tools. The tool isbn_classify doesn't seem to work:
>
> ```
> $ isbn_classify 978-3838685151
> /nix/store/3ps4gsfjswqd10rzz0griw88xs7k9cbq-python3.13-isbnlib-3.10.14/lib/python3.13/site-packages/isbnlib/registry.py:6: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
>   from pkg_resources import iter_entry_points
> Usage: isbn_classify ISBN
> ```
Seems to be an upstream issue https://github.com/xlcnd/isbntools/issues/126
