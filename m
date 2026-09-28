From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Mon, 28 Sep 2026 15:25:05 +0000
Message-ID: <545221.r5340884279@nixpkgs.nixlore.dev>
In-Reply-To: <545221@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221#pullrequestreview-5340884279
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you squash the 2 last commits into the first one? So we only have one commit in this PR (the version bump)

Also, you removed `PYTHONDONTWRITEBYTECODE=1`, but this makes the package unreproducible. Could you add it back, so we leave out `__pycache__`?

I think it would also be great to get this package to use `buildPythonApplication` instead in the future, in a separate PR.
