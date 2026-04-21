From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix unit: RequiresMountsFor for stateful directories
Date: Tue, 21 Apr 2026 07:29:41 +0000
Message-ID: <505449.c4286675975@nixpkgs.nixlore.dev>
In-Reply-To: <505449@nixpkgs.nixlore.dev>
References: <505449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505449#issuecomment-4286675975
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this (and #505454 and #505456). I don't really [see many examples of this in nixpkgs for comparable services](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20RequiresMountsFor&type=code&p=1) so it's hard to form an opinion, but it does indeed seem harmless. On the other hand, it's not unusual to have to tweak systemd units to account for local configuration, and it's easy to do so. The use case isn't specific to impermanence/preservation, though: imagine if you had data on an NFS mount. Overall I'm somewhat in favour of merging this.
