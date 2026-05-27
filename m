From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: SSO hangs
Date: Wed, 27 May 2026 13:06:36 +0000
Message-ID: <524832.c4554762263@nixpkgs.nixlore.dev>
In-Reply-To: <524832@nixpkgs.nixlore.dev>
References: <524832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524832#issuecomment-4554762263
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem must be with `zopen`. It looks like there are paths that ought to be patched there which aren't.
https://github.com/NixOS/nixpkgs/pull/397036 In this issue there was a bit that was commented out @Yarny0
