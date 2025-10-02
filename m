From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: fix tests on pkgsMusl.pkgsLLVM
Date: Thu, 02 Oct 2025 08:02:10 +0000
Message-ID: <446393.c3359727260@nixpkgs.nixlore.dev>
In-Reply-To: <446393@nixpkgs.nixlore.dev>
References: <446393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446393#issuecomment-3359727260
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I would have rather this hadn't been merged for now — for one thing it's a conditional patch application, which we broadly discourage, and its upstream status is still unclear, so we don't know what the path to removing it in future is.
