From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: use new upstream source
Date: Sun, 01 Nov 2026 12:08:06 +0000
Message-ID: <581377.c6557720655@nixpkgs.nixlore.dev>
In-Reply-To: <581377@nixpkgs.nixlore.dev>
References: <581377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581377#issuecomment-6557720655
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport to 26.05 considering that?

Note https://github.com/NixOS/nixpkgs/pull/515225 fixes a very similar problem: backporting this change doesn't help much if that one isn't also backported. And unfortunately for that one the previous version is no longer there, so it needs an actual upgrade.

(On the other hand this seems quite safe, the only real problem is the number of rebuilds...)
