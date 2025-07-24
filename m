From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontforge-gtk: crash on malloc error
Date: Thu, 24 Jul 2025 21:47:10 +0000
Message-ID: <428151.c3115077709@nixpkgs.nixlore.dev>
In-Reply-To: <428151@nixpkgs.nixlore.dev>
References: <428151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428151#issuecomment-3115077709
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce it on a fresh install of Debian 12 (VM), with FontForge installed by `apt install fontforge` and the font files copied from the `material-symbols` package of nixpkgs. Therefore, I don't think this is a packaging problem but rather an upstream bug. I think it would be better if you report the issue to the upstream repo (and close this one).
