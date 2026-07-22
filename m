From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.javaProperties: use structuredAttrs instead of passAsFile
Date: Wed, 22 Jul 2026 13:32:18 +0000
Message-ID: <530355.r4754861896@nixpkgs.nixlore.dev>
In-Reply-To: <530355@nixpkgs.nixlore.dev>
References: <530355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530355#pullrequestreview-4754861896
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only remaining feedback is that it'd be nice to use `NIX_ATTRS_JSON_FILE` instead of `builtins.toJSON`.

That's non blocking, and has it's own `value=null` footguns, so let's merge as is for now.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
