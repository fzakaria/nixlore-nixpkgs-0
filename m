From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: expose default `grammarsOverlay`
Date: Thu, 08 Oct 2026 11:07:43 +0000
Message-ID: <562257.r5455617388@nixpkgs.nixlore.dev>
In-Reply-To: <562257@nixpkgs.nixlore.dev>
References: <562257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562257#pullrequestreview-5455617388
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not for bikeshedding but what if we put `defaultGrammarsOverlay` in the big `let` and then we `inherit` it in `passthru`? Just for readability.
