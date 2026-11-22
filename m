From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: drop
Date: Sun, 22 Nov 2026 23:36:02 +0000
Message-ID: <590978.c7087693654@nixpkgs.nixlore.dev>
In-Reply-To: <590978@nixpkgs.nixlore.dev>
References: <590978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590978#issuecomment-7087693654
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Colin (2026-11-22 23:08 CET):
> i'm hesitant to drop this without knowing more, because despite no
> upstream activity it //does// seem to work still. @pacien if you're just
> wanting to step down as the maintainer for this package, i would be fine
> taking over that role for you instead.

I recalled that the local sponsorblock database download was no longer
possible, but I forgot that the plugin could also query the replacing API.
My bad!

So yes, transferring maintainership would be the better option especially
if the package still has users.
I've open a new PR at: https://github.com/NixOS/nixpkgs/pull/591904
Thank you!
