From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.matplotlib: 3.10.9 -> 3.11.0
Date: Mon, 15 Jun 2026 13:11:28 +0000
Message-ID: <530985.c4708265374@nixpkgs.nixlore.dev>
In-Reply-To: <530985@nixpkgs.nixlore.dev>
References: <530985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530985#issuecomment-4708265374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You surely built it, but not on the target branch, and it therefore broke.
```
> * Getting build dependencies for wheel...
>
> ERROR Missing dependencies:
> 	setuptools_scm<10,>=7
```
