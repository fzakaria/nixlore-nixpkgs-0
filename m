From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate kmymoney and alkima to by-name
Date: Sun, 07 Sep 2025 15:51:36 +0000
Message-ID: <439244.r3194500493@nixpkgs.nixlore.dev>
In-Reply-To: <439244@nixpkgs.nixlore.dev>
References: <439244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439244#pullrequestreview-3194500493
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, it's been a while since my last comment in https://github.com/NixOS/nixpkgs/pull/429383#pullrequestreview-3068080351, but it seems that the problem has returned: the first commit is not atomic and breaks eval.
