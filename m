From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.difftastic: patch executable path
Date: Sat, 08 Aug 2026 11:12:04 +0000
Message-ID: <550447.c5225844654@nixpkgs.nixlore.dev>
In-Reply-To: <550447@nixpkgs.nixlore.dev>
References: <550447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550447#issuecomment-5225844654
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would assume that pkgs.difftastic should be installed alongside emacsPackages.difftastic

Yes, normally you would need `pkgs.difftastic` somewhere in your `environment.systemPackages` or in your profile. when you just want to use difftastic from emacs however and not from the cli, then this changes makes it work out-of-the-box without needed configuration.
