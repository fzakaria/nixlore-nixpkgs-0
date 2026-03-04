From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deps-fnl: init at 0.2.5
Date: Wed, 04 Mar 2026 08:05:52 +0000
Message-ID: <484809.c3995926115@nixpkgs.nixlore.dev>
In-Reply-To: <484809@nixpkgs.nixlore.dev>
References: <484809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484809#issuecomment-3995926115
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be more bulletproof to refer to lua.pkgs rather than luaPackages, which is an alias that might miss lua user overrides if user didn't override luaPackages as well. I've seen fennel used mostly for neovim (and I might be totallly wrong) but if thats the case, maybe it's best to default to lua 5.1 ?
