From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: 1.29.6 -> 1.31.1
Date: Mon, 10 Aug 2026 14:47:27 +0000
Message-ID: <548721.c5241877796@nixpkgs.nixlore.dev>
In-Reply-To: <548721@nixpkgs.nixlore.dev>
References: <548721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548721#issuecomment-5241877796
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - the checks tests use `httptest.NewServer` and fail on Darwin with `listen ... bind: operation not permitted`.

Pushed `__darwinAllowLocalNetworking = true;`
