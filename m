From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Wed, 06 May 2026 08:48:50 +0000
Message-ID: <507424.c4386425517@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4386425517
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> find out that home manager's hyprland module and `xdg.portol` module overrides the search path and gtk portal installed through NixOS's `xdg.portal` module!

Good point, I forgot to take into account that home-manager modules also make their changes. And certainly didn't expect there to be a connection with grim! My assumptions were aligned with the issue of taking non-interactive screenshots on the hyprland portal. I believe I linked that issue in earlier comments. 

I saw there is a page for Flameshot on the official NixOS wiki, and it might be time to update the entry, given the changes in v14. I'll compile all that's been found so far, see how referencing/crediting is done in the guidelines, and edit the page soon.
