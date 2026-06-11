From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.parsnip: 0.5.0 -> 0.6.0
Date: Thu, 11 Jun 2026 08:23:17 +0000
Message-ID: <530546.r4474963022@nixpkgs.nixlore.dev>
In-Reply-To: <530546@nixpkgs.nixlore.dev>
References: <530546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530546#pullrequestreview-4474963022
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd like the commit log to be as follows:

```
python3Packages.parsnip: use src.tag and `finalAttrs` pattern
python3Packages.pycifrw: init at ...
python3Packages.parsnip: enable tests
python3Packages.parsnip: 0.5.0 -> 0.6.0
```

So it will be clear that `pycifrw` was needed for the tests, and that tests could have been enabled before the version bump. I will work on that in a few hours if you won't do it.
