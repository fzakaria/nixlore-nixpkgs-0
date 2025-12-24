From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: 0.8.119 -> 0.8.121
Date: Wed, 24 Dec 2025 12:17:41 +0000
Message-ID: <473733.r3610860183@nixpkgs.nixlore.dev>
In-Reply-To: <473733@nixpkgs.nixlore.dev>
References: <473733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473733#pullrequestreview-3610860183
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The darwin failures seem to be caused by some DNS issue on GitHub Action runners:
```
fatal: unable to access 'https://github.com/marzer/tomlplusplus/': Could not resolve host: github.com (Could not contact DNS servers)
```
I've successfully built it manually on darwin community runner.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
