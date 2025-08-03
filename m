From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: validate config at build time
Date: Sun, 03 Aug 2025 19:27:48 +0000
Message-ID: <429986.c3148649674@nixpkgs.nixlore.dev>
In-Reply-To: <429986@nixpkgs.nixlore.dev>
References: <429986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429986#issuecomment-3148649674
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! That is what I was afraid of. We could now add guidance to disable this, if your config needs to access paths outside what is built with your nixos configuration.
