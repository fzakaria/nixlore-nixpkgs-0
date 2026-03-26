From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Make overridable
Date: Thu, 26 Mar 2026 12:48:05 +0000
Message-ID: <503686.c4134456067@nixpkgs.nixlore.dev>
In-Reply-To: <503686@nixpkgs.nixlore.dev>
References: <503686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503686#issuecomment-4134456067
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this help injecting patches specifically?

I see two valid ways:

- in the nixpkgs import, add an overlay a la `nixos-test-driver = prev.nixos-test-driver.override...` (which is what i tested)
- what you just tried totally makes sense, although that would not use the `hostPkgs`

I am not sure at this point if we should fix the way you just tried or remove it, as we can still go the nixpkgs overlays route - this might also reduce the complexity of my PR. What do you think?
