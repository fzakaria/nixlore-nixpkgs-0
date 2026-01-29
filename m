From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpd: allow to explicitly close firewall without a warning
Date: Thu, 29 Jan 2026 11:04:08 +0000
Message-ID: <484995.c3816954779@nixpkgs.nixlore.dev>
In-Reply-To: <484995@nixpkgs.nixlore.dev>
References: <484995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484995#issuecomment-3816954779
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, I see this as an improvement and I see no issue with this PR from that standpoint.

Yes I agree. Adding such a warning could be a nice feature to any module that has both `openFirewall` option and a "bind address" option such as mpd's `bind_to_address`. I personally don't maintain enough services to push that, but I think it should help users avoid bashing their head when their services are running but are not accessible from outside.

> I think this is still a little odd, for lack of a better term, because this is very different from how most any other service operates in nixpkgs.

Thanks for the approval. Could you please test this with your config, I really want to make sure it works for you with those non-trivial network interfaces.
