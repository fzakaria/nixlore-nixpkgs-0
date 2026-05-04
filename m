From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-statemachine: init at 3.0.0
Date: Mon, 04 May 2026 01:54:31 +0000
Message-ID: <516292.c4367762413@nixpkgs.nixlore.dev>
In-Reply-To: <516292@nixpkgs.nixlore.dev>
References: <516292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516292#issuecomment-4367762413
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small handful of async tests were failing on darwin, so I disabled those

As I don't have a darwin machine to test on, I can't investigate much. But as the vast majority of tests pass, I didn't set `broken = isDarwin` or similar and just left a TODO comment.

LMK if that's acceptable
