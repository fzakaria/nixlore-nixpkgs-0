From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: suggest `overrideScope` for overriding library versions
Date: Sat, 21 Nov 2026 12:14:00 +0000
Message-ID: <589099.rc4652400153@nixpkgs.nixlore.dev>
In-Reply-To: <589099.patch.9846d1c723c4@nixpkgs.nixlore.dev>
References: <589099@nixpkgs.nixlore.dev> <589099.patch.9846d1c723c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589099#discussion_r4652400153
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -2244,6 +2244,8 @@ The following rules are desired to be respected:
>  * Only unversioned attributes (e.g. `pydantic`, but not `pydantic_1`) can be included in `dependencies`,
>    since due to `PYTHONPATH` limitations we can only ever support a single version for libraries
>    without running into duplicate module name conflicts.
> +  However, Python applications may use `python3Packages.overrideScope`
> +  to [override Python packages](#overriding-python-packages) and their versions for the whole Python package set.

Since this is a list of "rules", starting with "However, …" reads a bit strange. But I'm not familiar with Python packaging, so if it's obvious that "overriding packages/versions for the whole Python package set" is an alternative to trying to "include versioned attributes in `dependencies`", then it's fine.
