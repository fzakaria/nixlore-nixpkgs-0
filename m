From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 19 Mar 2026 21:02:01 +0000
Message-ID: <446307.c4093269012@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4093269012
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj 

> setupConfigDirs setup script isn't called any more (the line is commented). It was definitely needed, unless you found a proper way to do it?

I didn't see a reason why this is needed (anymore?). Tbh. too much time has passed now and I couldn't remember why this was needed anymore, so I tried to remove it and my test worked fine :eyes: do you remember the moment you really needed it?

> the 2 maybeTouchFile statements were removed from the install script. These are necessary in a virgin install: an empty file triggers a warning in cscli, whereas no file makes it crash.

Wait, you mean that one of the subcommands of `cscli` will crash if those files don't exist?

> the 2 maybeInstallConfigFile statements that have been commented out, IIRC are needed for some cscli subcommands to work

damn....
