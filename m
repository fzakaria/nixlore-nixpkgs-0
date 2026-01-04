From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Sun, 04 Jan 2026 15:12:06 +0000
Message-ID: <474920.c3708169057@nixpkgs.nixlore.dev>
In-Reply-To: <474920@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#issuecomment-3708169057
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not happy with my naming at first but I am now at peace with the result. Merging but we can still bikeshed if need be before next release. I think I will add a `luaDeps` settings to deal with lua plugin transitive dependencies that are forgotten by the wrapper (try installing vimPlugins.neorg and notice how it complains about the missing lua-utils)
