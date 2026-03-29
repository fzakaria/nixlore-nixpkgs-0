From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _4ti2: patch in absolute path to `which`
Date: Sun, 29 Mar 2026 21:50:25 +0000
Message-ID: <504728.c4151158085@nixpkgs.nixlore.dev>
In-Reply-To: <504728@nixpkgs.nixlore.dev>
References: <504728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504728#issuecomment-4151158085
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does suffice.

But:
- it leaves `4ti2` with an undeclared runtime dependency on `which`, and
- it would have to be done anytime a script from `4ti2` is run in such a restricted environment (which admittedly is not likely to happen very often).
