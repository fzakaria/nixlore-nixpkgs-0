From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: avoid redundant bothHave closure and opt.options
Date: Tue, 03 Nov 2026 14:23:06 +0000
Message-ID: <582387.c6606311621@nixpkgs.nixlore.dev>
In-Reply-To: <582387@nixpkgs.nixlore.dev>
References: <582387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582387#issuecomment-6606311621
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I'm here, here's another small cleanup patch:

Merged the cleanup patch.

Let's do the length specialization separate.

applyModuleArgs: i've been interested in some sort of lazy-attr/proxy (https://github.com/NixOS/nix/compare/master...flox:nix:dynamic_select was a quick hack that seemed powerful)

haskell-modules: also yup, can we mitigate that one by breaking it up into smaller pieces, only forced as needed?
