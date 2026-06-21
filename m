From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.0.17 -> 1.1.20
Date: Sun, 21 Jun 2026 14:21:18 +0000
Message-ID: <533592.c4762262870@nixpkgs.nixlore.dev>
In-Reply-To: <533592@nixpkgs.nixlore.dev>
References: <533592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533592#issuecomment-4762262870
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be caused by a feature that linkers will only look for symbols in the libraries before the current one.
