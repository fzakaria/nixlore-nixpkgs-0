From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sat, 06 Jun 2026 18:01:23 +0000
Message-ID: <528151.c4639912287@nixpkgs.nixlore.dev>
In-Reply-To: <528151@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#issuecomment-4639912287
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> kdePackages is special because it uses unified KDE tooling for package set maintenance. It should not be flattened.

Are you saying you are against e.g including packages like `fcitx5-configtool` and `fcitx5-with-addons` in `kdePackages`? I won't mind moving them to top-level.
