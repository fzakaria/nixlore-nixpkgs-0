From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] immich: 2.7.5 -> 3.0.1
Date: Fri, 10 Jul 2026 16:56:25 +0000
Message-ID: <539560.c4937613241@nixpkgs.nixlore.dev>
In-Reply-To: <539560@nixpkgs.nixlore.dev>
References: <539560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539560#issuecomment-4937613241
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess as we can't really be sure that this won't break people's setups, the safe option is to expose immich 3.x under a new immich_3 attribute for 26.05. That way users can actively opt into it.

Though there are two issues with this approach: how do we notify users of the presence of this, without sounding an annoying eval-time warning when 2.x is pulled. Additionally, this will make migrating from 26.05 to 26.11 or unstable a little more annoying.
