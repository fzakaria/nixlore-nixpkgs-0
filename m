From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 14:03:29 +0000
Message-ID: <476644.c3708114103@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3708114103
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alapshin can you `fetchpatch` this commit?
> 
>     * [beancount/fava@91fba48](https://github.com/beancount/fava/commit/91fba48fe22f5061b03b2f4d0f7ea3624d0f3a1b)

Decided to just update fava to latest version which contains this fix. However, there was another issue with failing tests. PR for it opened upstream https://github.com/beancount/fava/pull/2176 and patch fetched via fetchpatch2
