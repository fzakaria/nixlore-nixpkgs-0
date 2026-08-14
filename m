From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dirsearch: 0.4.3 -> 0.5.0, add top level alias (with toPythonApplication)
Date: Fri, 14 Aug 2026 16:21:33 +0000
Message-ID: <552696.c5295634031@nixpkgs.nixlore.dev>
In-Reply-To: <552696@nixpkgs.nixlore.dev>
References: <552696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552696#issuecomment-5295634031
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to just need `__darwinAllowLocalNetworking = true;` to get past the tests
