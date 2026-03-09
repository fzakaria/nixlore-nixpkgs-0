From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wal-g: version update and major refactoring to allow handling of other databases
Date: Mon, 09 Mar 2026 13:00:00 +0000
Message-ID: <497414.c4023586268@nixpkgs.nixlore.dev>
In-Reply-To: <497414@nixpkgs.nixlore.dev>
References: <497414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497414#issuecomment-4023586268
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you do still need to provide `wal-g` as a package and phase that out in a later step, but maybe @NixOS/nixpkgs-vet know how to deal with this situation

I have deployed nixpkgs-vet locally, and tried another hack - replacing the package location - and it looks it works!

What do you think about the current concept?
