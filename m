From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: 5.6.0 -> 5.8.0
Date: Sun, 08 Feb 2026 18:15:26 +0000
Message-ID: <487455.c3867794193@nixpkgs.nixlore.dev>
In-Reply-To: <487455@nixpkgs.nixlore.dev>
References: <487455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487455#issuecomment-3867794193
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just manually checked, and this does indeed break irrd...

In fact, `irrd` [pins `limits` at 5.6.0](https://github.com/irrdnet/irrd/blob/0fd95020279060f2bc2816c0533c825e40f4c73c/pyproject.toml#L58C1-L59C1)
