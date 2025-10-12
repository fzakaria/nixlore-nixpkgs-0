From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{16,17}Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Sun, 12 Oct 2025 19:42:24 +0000
Message-ID: <451417.r3329449334@nixpkgs.nixlore.dev>
In-Reply-To: <451417@nixpkgs.nixlore.dev>
References: <451417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451417#pullrequestreview-3329449334
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> makes still possible to eval the drv just not possible to build

I'd argue that catching obvious errors is a feature, not a bug.

That being said, in this specific case you can even catch the error with `builtins.tryEval`.
