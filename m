From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Thu, 30 Jul 2026 14:28:15 +0000
Message-ID: <541813.c5132111216@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5132111216
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@staticdev most important things:
1. plugins are now in `pkgs.pkgsCross.wasi32.navidromePlugins` instead of `pkgs.navidromePlugins` which prevents us from importing the entire wasi32 from my original plan of calling `pkgsCross.wasi32.callPacakge`
2. New Documentation
