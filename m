From: "wrrrzr" <wrrrzr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/readline: init
Date: Wed, 10 Sep 2025 15:48:41 +0000
Message-ID: <441801.c3275548876@nixpkgs.nixlore.dev>
In-Reply-To: <441801@nixpkgs.nixlore.dev>
References: <441801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441801#issuecomment-3275548876
X-GitHub-Login: wrrrzr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like this, but in my opinion I don't really like the `programs.readline.rhel` option. I think it'd be great if you could make it a default of the other module options, and not as a standalone option.

What module? I think make this as standalone option is normal because `home-manager` also do default config via standalone option `programs.readline.includeSystemConfig` in home-manager
