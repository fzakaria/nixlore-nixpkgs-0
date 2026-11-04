From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: drop
Date: Wed, 04 Nov 2026 10:39:09 +0000
Message-ID: <582838.c6628609674@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838#issuecomment-6628609674
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 Unfortunately, it's quite a tough job to properly and responsibly keep browsers up to date. I'm sure you noticed that already. Thanks for being understanding!

And them only sporadically getting updates when committers, who aren't actually maintaining it, take a look is just not good enough.
[Opinion] I also think it's just not fair towards those other committers, who pick up the slack, because it takes time and energy away from other projects due to feeling obliged to look into unreviewed browser bumps first (because it's just so high risk) to ensure user safety.

You could consider maintaining this outside of nixpkgs (e.g. a flake and a cache in some other repo).
