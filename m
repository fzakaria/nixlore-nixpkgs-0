From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grayjay: unvendor and aarch64 support; curl-impersonate[Full]: add support for optional features/init
Date: Sat, 25 Jul 2026 23:41:58 +0000
Message-ID: <545422.c5081067426@nixpkgs.nixlore.dev>
In-Reply-To: <545422@nixpkgs.nixlore.dev>
References: <545422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545422#issuecomment-5081067426
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the changes to curl-impersonate should be split out into a separate PR. That this one is dependent upon. To keep package changes per PR transparent.

I'll just update the PR title, although even that's unnecessary; it's not uncommon for changes like this to touch multiple packages and it's okay as long as each _commit_ is separated well (which this is). It also doesn't make any nontrivial changes to curl-impersonate (it does still cause a rebuild because `postPatch` ends up with an extra newline IIRC).

> Able to go through the checklist at the top and tick off the stuff you have checked?

Done
