From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add security.run0 module
Date: Fri, 19 Dec 2025 09:08:36 +0000
Message-ID: <468166.c3674204623@nixpkgs.nixlore.dev>
In-Reply-To: <468166@nixpkgs.nixlore.dev>
References: <468166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468166#issuecomment-3674204623
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like that there are ideas what else could be supported by this. While such discussions are vital, they resemble "feature creep" in this PR, which solely proposes a minimal alias that swaps out extra-software like `sudo` by a builtin systemd solution, not more. The PR is sane as it is for certain documented use cases (the comments so far helped documenting and protecting this better).

We could have more stuff on top of that, but please let's not blow up this PR.
