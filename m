From: "emanueljg" <emanueljg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fixed-point args for derivation builders
Date: Wed, 08 Apr 2026 06:09:41 +0000
Message-ID: <489490.c4204192426@nixpkgs.nixlore.dev>
In-Reply-To: <489490@nixpkgs.nixlore.dev>
References: <489490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489490#issuecomment-4204192426
X-GitHub-Login: emanueljg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize why a lot of the trivial builders are written with the signatures that they have, it makes for very slightly more ergonomic ad-hoc drvs, but in a perfect world I feel like at least there'd be lambda formal (`f { ... }`) version for all of them. Currently AFAIK I don't think there's a Nix LSP that can do hover docs on args but I feel like stuff like that would be easier to implement with a uniform drv builder format. Maybe out-of-scope for this issue, I don't know.
