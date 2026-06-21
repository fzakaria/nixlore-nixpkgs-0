From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isbntools: init at 4.3.29
Date: Sun, 21 Jun 2026 12:06:30 +0000
Message-ID: <511790.r4539646822@nixpkgs.nixlore.dev>
In-Reply-To: <511790@nixpkgs.nixlore.dev>
References: <511790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511790#pullrequestreview-4539646822
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Trying it locally always prints a warning about deprecated pkg_resources in all tools.
The tool isbn_classify doesn't seem to work:
```
$ isbn_classify 978-3838685151
/nix/store/3ps4gsfjswqd10rzz0griw88xs7k9cbq-python3.13-isbnlib-3.10.14/lib/python3.13/site-packages/isbnlib/registry.py:6: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  from pkg_resources import iter_entry_points
Usage: isbn_classify ISBN
```
