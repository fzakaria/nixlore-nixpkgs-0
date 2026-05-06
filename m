From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Wed, 06 May 2026 07:16:13 +0000
Message-ID: <507424.c4385883544@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4385883544
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmkhitaryan Thank you! I didn't want to install wlr portal because IIRC hyprland recommended against installing it. 

Yes I can confirm your modification works, and it inspired me to check the implementation of `xdg.portal` options in NixOS modules and home manager, and find out that home manager's hyprland module and `xdg.portol` module overrides the search path and gtk portal installed through NixOS's `xdg.portal` module! That's why gtk portal is missing in the vm.nix I shared in my previous comment. It's easy to correct, just need to stick to home manager's implementation of `xdg.portal`.

Eventually I narrow it down to a bug between grim and hyprland and made a reply at original thread https://github.com/flameshot-org/flameshot/issues/4639#issuecomment-4385844069
