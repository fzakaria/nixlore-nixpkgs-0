From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.{clay,openapi3-code-generator}: Add turion as maintainer
Date: Thu, 23 Oct 2025 15:05:07 +0000
Message-ID: <454935.r3370467341@nixpkgs.nixlore.dev>
In-Reply-To: <454935@nixpkgs.nixlore.dev>
References: <454935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454935#pullrequestreview-3370467341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` to actually add yourself to the nix files as well.

Also note the commit message needs a `:` after the package name(s). The whitespace after `,` would also be a problem for ofborg, I believe, if this were to cause any rebuilds (which it doesn't). Finally it's better to put your actual name/handle into the commit message, because the merge commit will not have any reference to you, but only to the committer - but the committer is not the person adding themselves ;)

```diff
-haskellPackages.{clay, openapi3-code-generator} Add myself as maintainer
+haskellPackages.{clay,openapi3-code-generator}: Add turion as maintainer
```
