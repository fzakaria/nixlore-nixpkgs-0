From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Fri, 13 Mar 2026 16:09:57 +0000
Message-ID: <498801.c4056259019@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4056259019
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exactly :) - your experiment was valuable in confirming that it's the journalctl running in the background that was messing with your FIDO (though it remains strange).

I think I kind know why: probably the `journalctl` output is being consumed by the FIDO/sudo password prompt.
