From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 02:37:06 +0000
Message-ID: <553735.c5322794651@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5322794651
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another alternative is having `mkEnableOption' "description" default` also increase the arity. So `mkEnableOption' "my feature" true` would work, and it's less error prone.

I'm not sure which I prefer, but I'm leaning this way so it's less of a "one character difference inverts it" and more of a convenient opt-in that's more configurable

edit: didn't see @Eveeifyeve's suggestion until after I commented; it is a similar idea.
