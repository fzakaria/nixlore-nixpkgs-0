From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Mon, 28 Sep 2026 23:43:13 +0000
Message-ID: <541612.c5880821555@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-5880821555
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood, thanks for the excellent suggestion. I've restructured the PR to move `whisparr` -> `whisparr_2` and to create a new `whisparr_3` package.

The only thing I wasn't sure about was whether to leave an unversioned `whisparr` around and pointing at v2. Right now the PR removes `whisparr` entirely and throws if it's accessed, but I'm happy to point it at either v2 or v3 if preferred.
