From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotdoc: migrate to by-name
Date: Tue, 12 May 2026 06:07:29 +0000
Message-ID: <519211.c4427777094@nixpkgs.nixlore.dev>
In-Reply-To: <519211@nixpkgs.nixlore.dev>
References: <519211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519211#issuecomment-4427777094
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hotdoc: migrate to by-name
> Commits 1
> 10. rebuild-linux: 5000+

IMHO, "migrate to by-name" should be non-functional / not cause rebuilds. Please factor out the rebuilding stuff in separate commit(s).
