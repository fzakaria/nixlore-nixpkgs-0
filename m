From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 27 Jul 2026 17:11:00 +0000
Message-ID: <543446.c5094404472@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5094404472
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use flatpaks so can't comment on that but ssh works fine (including to hosts that have nu set as default shell). With that said why is user shell even a configurable option if NixOS will subtly break when it's set to not-bash? Unless the relevant configuration all happens via environment variables in which case a better solution would be to add them to auto-loaded nushellconfig, not force users to put on a bash shaped condom.
