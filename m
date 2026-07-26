From: "skwig" <skwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freelens-bin: 1.10.2 -> 1.10.3
Date: Sun, 26 Jul 2026 11:47:17 +0000
Message-ID: <545811.c5083331676@nixpkgs.nixlore.dev>
In-Reply-To: <545811@nixpkgs.nixlore.dev>
References: <545811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545811#issuecomment-5083331676
X-GitHub-Login: skwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package name should not end with `-bin` and instead meta.sourceProvenance should be set accordingly.

@SuperSandro2000 In retrospect I agree. A `-bin` suffix was added based on a suggestion on the intial PR to differentiate from a future potential `fromSource` version of freelens.

There is a open PR https://github.com/NixOS/nixpkgs/pull/537587 to have a `fromSource` version of `freelens`, so this `-bin` package can get sunset altogether.
