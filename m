From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.discid: 1.3.0 -> 1.4.0
Date: Mon, 13 Apr 2026 10:06:59 +0000
Message-ID: <505135.r4097893202@nixpkgs.nixlore.dev>
In-Reply-To: <505135@nixpkgs.nixlore.dev>
References: <505135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505135#pullrequestreview-4097893202
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider splitting the output into `out` and `doc` to reduce runtime closure sizes. See the reference manual on [multiple-output packages](https://nixos.org/manual/nixpkgs/unstable/#chap-multiple-output) and [using `sphinxHook`](https://nixos.org/manual/nixpkgs/unstable/#using-sphinxhook).
