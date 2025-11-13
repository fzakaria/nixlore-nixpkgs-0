From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jsonrpc-server: drop
Date: Thu, 13 Nov 2025 18:09:55 +0000
Message-ID: <460711.r3461049903@nixpkgs.nixlore.dev>
In-Reply-To: <460711@nixpkgs.nixlore.dev>
References: <460711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460711#pullrequestreview-3461049903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It would help if people actually looked at this package instead of.. discussing in tons of comments how this can't be political. Only by discussing it that way, you *are* making it political.

Thank you, @Mic92, because you didn't fall for the trap. You just suggested an improvement to the throw message, which was already implemented by @vcunat. Thank you as well.

For everyone on the sidelines: @Mic92 is the package maintainer. **He, as the package maintainer, said this package is unused!**

Let's have a look at why this is:
- In https://github.com/NixOS/nixpkgs/pull/46563 it was introduced as a *dependency* of `python3Packages.python-language-server`.
- In https://github.com/NixOS/nixpkgs/pull/185071, `python3Packages.python-language-server` was *removed*.
- Its successor is `python3Packages.python-lsp-server` which doesn't use it.

Stuff added as dependency should be removed when not used anymore. That's the case here. The commit message and `throw` message all say the same. The release team approved for the timing of the change, this is good to go.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
