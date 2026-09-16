From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: recreate module symlinks on every launch
Date: Wed, 16 Sep 2026 04:47:41 +0000
Message-ID: <530640.c5692188332@nixpkgs.nixlore.dev>
In-Reply-To: <530640@nixpkgs.nixlore.dev>
References: <530640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530640#issuecomment-5692188332
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, this PR completely broke the ability to use something like betterdiscordcli, which since there's no `withBetterDiscord` option (yet), means that there's no supported way of installing it (at least not without using `overrideAttrs` to undo this PR).
