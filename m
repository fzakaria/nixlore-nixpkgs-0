From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linux_hardened: only provide latest LTS and latest stable version
Date: Tue, 12 Aug 2025 16:06:19 +0000
Message-ID: <432561.r3111677635@nixpkgs.nixlore.dev>
In-Reply-To: <432561@nixpkgs.nixlore.dev>
References: <432561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432561#pullrequestreview-3111677635
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the state of the update script. I *believe* it type‐checked when I first wrote it, but it’s been many years.

As I said before, this seems like a fine change to me in principle. I haven’t looked at the update script changes in depth. I did mention in previous discussions that “the latest LTS/stable release” and “the latest LTS/stable release that there are hardened patches for” are not necessarily the same, although I believe that back in the day the lag time was only on the order of days. I am not sure if that is still the case, or if the approach here handles it (I guess it seems like it would mostly be manual, which seems fine?).

Apologies for the maintenance burden caused by these downstream kernels. I think they’re higher‐value than some other variants we carry, but updates being broken is scary…

If you anticipate further fuss being caused by them, then I am personally okay if you just wanted to drop them entirely, since I realize that I have done almost nothing to keep them in a good state over the years.
