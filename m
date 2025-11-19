From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Wed, 19 Nov 2025 16:04:14 +0000
Message-ID: <463029.c3553509919@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-3553509919
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `nixos-rebuild{-ng}` it is important that we can kill the user activation when the user press `Ctrl+C`. A quickly glance at this PR seems to suggest that this is not true anymore

Good point.

> in general I want us to rethink about the usage of `systemd-run` as the activation, because it was originally introduced exactly to avoid issues during network disconnections via remote activations. If this is not working maybe we need to drop `systemd-run` altogether, this would definitely make the code easier to reason.

How would you deal with network disconnections during remote activations in that case?

> Anyhow, I am blocking this PR from being merged at least until the cut-off for the release-25.11

That's reasonable.
