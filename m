From: "kiljacken" <kiljacken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: define cache directories
Date: Sat, 01 Aug 2026 19:49:58 +0000
Message-ID: <545924.c5153133589@nixpkgs.nixlore.dev>
In-Reply-To: <545924@nixpkgs.nixlore.dev>
References: <545924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545924#issuecomment-5153133589
X-GitHub-Login: kiljacken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunate, but stuff like this happens/has to happen to facilitate improvement. I for one do not expect my own manual overrides of internal NixOS service definitions to last forever undisturbed because NixOS maintainers can't be expected to respect backwards compatibility forever in anything except explicitly exposed and supported [options](https://search.nixos.org/options?channel=unstable&query=services.&type=options). When some use case is common enough to force numerous users to implement the same type of workaround in their own way, it is likely a missing feature or a bug and if one of those users can come up with a sane default they can make an upstream contribution so future users don't have to reinvent the same workaround themselves unless they really want to.

I totally get that, just wanted to raise it in case it wasn't intentional.
