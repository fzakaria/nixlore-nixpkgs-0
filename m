From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init typos check
Date: Tue, 10 Feb 2026 23:07:23 +0000
Message-ID: <455924.rc2790710710@nixpkgs.nixlore.dev>
In-Reply-To: <455924.patch.e73d67f8c6dc@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev> <455924.patch.e73d67f8c6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924#discussion_r2790710710
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/typos.toml b/ci/typos.toml
> @@ -0,0 +1,72 @@
> +[default]
> +locale = "en"

We should aggree on this
```md
Type: String (en, en-us, en-gb, en-ca, en-au)
Default: en
English dialect to correct to.

If set to en, words will be corrected to the closest spelling, regardless of which dialect that correction is part of.
```
