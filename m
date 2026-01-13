From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Tue, 13 Jan 2026 21:24:02 +0000
Message-ID: <477313.c3746638071@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#issuecomment-3746638071
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this make any difference? It seems to work fine with just `setuptools-scm`.

I think specifying `setuptools` directly is sensible instead of relying on it being a dependency of `setuptools-scm`.
See: https://github.com/3-manifolds/tkinter_gl/blob/main/pyproject.toml#L3
