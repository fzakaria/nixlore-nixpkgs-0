From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oauth2-proxy: require secrets be put in files
Date: Mon, 09 Feb 2026 13:30:00 +0000
Message-ID: <470783.c3871720076@nixpkgs.nixlore.dev>
In-Reply-To: <470783@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783#issuecomment-3871720076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is using `assertions` for only this 1 check fine, or should I revert to a conditional `mkDefault`?

I think so. Otherwise we will hopefully receive helpful feedback if we assessed the situation wrong.
