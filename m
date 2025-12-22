From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roundcube: extra plugins aren't integrated properly
Date: Mon, 22 Dec 2025 10:24:25 +0000
Message-ID: <468713.c3681424018@nixpkgs.nixlore.dev>
In-Reply-To: <468713@nixpkgs.nixlore.dev>
References: <468713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468713#issuecomment-3681424018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so I think we're aligned on the problem then. And I have the exact same problem which is why I decided to revisit this in the future (no guarantees on time).

I'd recommend to leave this open for tracking and just recycle the nixos nginx config we have here as much as possible (the `return 404;` part and using `cfg.package` as root).
