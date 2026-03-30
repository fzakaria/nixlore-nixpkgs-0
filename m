From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: fix tests evaluation
Date: Mon, 30 Mar 2026 22:24:31 +0000
Message-ID: <505112.r4033611253@nixpkgs.nixlore.dev>
In-Reply-To: <505112@nixpkgs.nixlore.dev>
References: <505112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505112#pullrequestreview-4033611253
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested evaluating `python3Packages.torch-bin.tests`. And no more call sites of ../test in pkgs/development/python-modules/torch

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
