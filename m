From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: navidrome
Date: Mon, 23 Feb 2026 15:12:27 +0000
Message-ID: <481611.c3945337536@nixpkgs.nixlore.dev>
In-Reply-To: <481611@nixpkgs.nixlore.dev>
References: <481611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481611#issuecomment-3945337536
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/golang/go/issues/77387 looks like this was a go regression.
Homebrew backported a workaround in https://github.com/Homebrew/homebrew-core/pull/265724

Guessing (need to find out for sure) that unstable has [the fix](https://github.com/golang/go/commit/28fbdf7acb4146b5bc3d88128e407d1344691839) and that's why unstable builds without setting the cflag override.
