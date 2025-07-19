From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 14:53:57 +0000
Message-ID: <426649.c3092392738@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092392738
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is sloppy coding on the part of the imageio module. When I took a look at it yesterday, I found that there were a lot of string comparisons trying to make sense of something that needs to be parsed not string compared.

It doesn't look like that to me. These test cases are properly marked with `needs_internet` - but pytest selects the wrong tests for us.

https://github.com/search?q=repo%3Aimageio%2Fimageio%20needs_internet&type=code
