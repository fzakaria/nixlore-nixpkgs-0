From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 19:12:26 +0000
Message-ID: <427145.c3229444231@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3229444231
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A great. 1k seems fine to me, too and I also think that we know what we are doing.

Afaict our hydra job is currently always triggered manually (by sterni, rarely by me, we should get you permissions for that). Then we would just have two different jobsets targeting the same branch which we would just trigger manually when relevant but not at the same time.
