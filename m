From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: allow empty settings
Date: Wed, 08 Apr 2026 23:58:44 +0000
Message-ID: <506939.c4210498421@nixpkgs.nixlore.dev>
In-Reply-To: <506939@nixpkgs.nixlore.dev>
References: <506939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506939#issuecomment-4210498421
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about allowing the user to specify an arbitrary configuration file instead?
I think this would be the most general solution, where paths like `/etc/sing-box/config.json` or `${./files/someConfig.json}` are accepted. Your traditional case should still be covered (by replacing `/etc/sing-box/config.json` manually)
`settings` module is a Nix-specific thing, people usually share `.json` configurations. Sometimes it's easier to keep config in a portable format.
