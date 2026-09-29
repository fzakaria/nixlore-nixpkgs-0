From: "maxdeviant" <maxdeviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.1.283 -> 2.1.284
Date: Tue, 29 Sep 2026 19:25:56 +0000
Message-ID: <567989.c5897121421@nixpkgs.nixlore.dev>
In-Reply-To: <567989@nixpkgs.nixlore.dev>
References: <567989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567989#issuecomment-5897121421
X-GitHub-Login: maxdeviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the bump! 🙌
> 
> Could you please also update the vscode plugin in lockstep (see previous prs, e.g. #566354)? 2.1.284 is already on the marketplace. That makes backports easier as well ;)
> 
> The updater handles both in one go:
> 
> ```
> nix-shell maintainers/scripts/update.nix --arg predicate \
>   '(path: pkg: builtins.elem path [["claude-code"] ["vscode-extensions" "anthropic" "claude-code"]])'
> ```

Sure thing!

Bumped in https://github.com/NixOS/nixpkgs/pull/567989/commits/768b21a41c6a4365db071b0f2cb13f3f2ecf9b9e.
