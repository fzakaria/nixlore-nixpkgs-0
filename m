From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Sat, 17 Oct 2026 20:03:07 +0000
Message-ID: <574002.r5559191820@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#pullrequestreview-5559191820
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first batch of comments from me reading through the code + clanker inspection. I am still building the artifacts locally to try them out (and confirm or refute a few potential findings in runtime).

---

On this branch, I hit an issue with Python `typer` failing in its test suite. This is unrelated to this series, but it slowed me down a bit on the path to artifacts. In case someone else is looking at the series, I suggest to set `doCheck = false` in `typer`.
