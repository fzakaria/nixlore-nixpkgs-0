From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.replicate: disable on python 3.14
Date: Sun, 10 May 2026 22:14:16 +0000
Message-ID: <518598.r4259986905@nixpkgs.nixlore.dev>
In-Reply-To: <518598@nixpkgs.nixlore.dev>
References: <518598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518598#pullrequestreview-4259986905
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like upstream added some basic support for `pydantic.v1` under Python 3.14 in [pydantic 2.13.0](https://github.com/pydantic/pydantic/releases/tag/v2.13.0), but we're still on 2.12.5, so disabling is fine for now.

Reviewed-by: thunze <thunze@users.noreply.github.com>
