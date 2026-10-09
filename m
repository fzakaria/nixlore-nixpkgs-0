From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: expose default `grammarsOverlay`
Date: Fri, 09 Oct 2026 02:08:14 +0000
Message-ID: <562257.c6072798390@nixpkgs.nixlore.dev>
In-Reply-To: <562257@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257#issuecomment-6072798390
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not for bikeshedding but what if we put `defaultGrammarsOverlay` in the big `let` and then we `inherit` it in `passthru`? Just for readability.

It's fine I guess. Smaller diff as well.
