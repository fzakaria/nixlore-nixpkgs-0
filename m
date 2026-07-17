From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] buildbox: 1.4.11 -> 1.4.13
Date: Fri, 17 Jul 2026 21:47:47 +0000
Message-ID: <540807.c5007766791@nixpkgs.nixlore.dev>
In-Reply-To: <540807@nixpkgs.nixlore.dev>
References: <540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540807#issuecomment-5007766791
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit you reference goes from 11 to 13, but the patch you submitted goes from 6 to 13.

This means that there is commit missing that goes from 6 to 11.

> Manual backport to release-26.05, of https://github.com/NixOS/nixpkgs/pull/539635, because the bot-based backport failed.

The automated backport failed, because the update does not apply cleanly without the intermediate commit.
