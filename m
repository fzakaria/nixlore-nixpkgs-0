From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rstr: 3.2.2 -> 4.0.0
Date: Thu, 26 Nov 2026 07:32:51 +0000
Message-ID: <593432.r6070089501@nixpkgs.nixlore.dev>
In-Reply-To: <593432@nixpkgs.nixlore.dev>
References: <593432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593432#pullrequestreview-6070089501
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The [release notes](https://github.com/leapfrogonline/rstr/blob/4.0.0/RELEASE_NOTES) mention:

```
- Behavior change: explicit repeats (e.g. `a{1000}`) are not restricted by star_plus_limit
```

but that does not seem likely to cause any dramas or incompatibilities with downstream packages.

Reviewed-by: danc86 <danc86@users.noreply.github.com>
