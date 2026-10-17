From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Sat, 17 Oct 2026 10:26:15 +0000
Message-ID: <546421.c6232798474@nixpkgs.nixlore.dev>
In-Reply-To: <546421@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#issuecomment-6232798474
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, just two things shellcheck found (sorry for not noticing them earlier).
> 
> Also, `-noout` is used instead of `--noout`, which seems to work but is documented nowhere (?).
> Maybe switch to using `--noout`.

I presumably got it from the xmllint examples. It's been quite some time since I authored this change.
