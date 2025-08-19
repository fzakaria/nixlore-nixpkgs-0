From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Tue, 19 Aug 2025 19:00:45 +0000
Message-ID: <435004.r3133465897@nixpkgs.nixlore.dev>
In-Reply-To: <435004@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#pullrequestreview-3133465897
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mostly good, a few little changes:

1. Some sanity checks
2. Remove `with lib;`
3. Use `python3Packages` rather than `python3.pkgs` because the latter doesn't splice correctly
4. Is there an upstream PR for the pyproject.toml? I would recommend putting your patch there if not, then fetching it.
