From: "oidro" <oidro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brygada-1918: use installFonts hook
Date: Fri, 01 May 2026 22:11:07 +0000
Message-ID: <515230.c4361879165@nixpkgs.nixlore.dev>
In-Reply-To: <515230@nixpkgs.nixlore.dev>
References: <515230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515230#issuecomment-4361879165
X-GitHub-Login: oidro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently missing `variable` fonts 🤔

The variable fonts get installed alongside the TrueType ones, I've come to think that having them in a separate directory didn't make a semantic difference in the first place?[^1]

[^1]: I thought it did when I first wrote the derivation, but `fc-match --all "Brygada 1918"` reports them all the same, with or without this patch.
