From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: add missing optional dependency
Date: Thu, 18 Dec 2025 03:12:05 +0000
Message-ID: <471410.c3668110173@nixpkgs.nixlore.dev>
In-Reply-To: <471410@nixpkgs.nixlore.dev>
References: <471410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471410#issuecomment-3668110173
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `puremagic` was added in this commit: https://github.com/dgtlmoon/changedetection.io/commit/b237fd7201b88c86235938808c565af231059c6e and `python-magic` removed. 

@hesiod can you remove the dependency on `python-magic` in this PR as well?
