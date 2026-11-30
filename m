From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 02:26:49 +0000
Message-ID: <552103.c7267012763@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7267012763
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also setting this up on a server. Almost done and no issues so far, except an API key I've created for admin via stalwart-cli keeps disappearing after `nixos-rebuild switch` but I suspect that's user error, learning lots...

for the fallback admin? i'd recommend provisioning a separate admin user, the fallback admin is rather "special" and shouldn't be relied on to hold any state, just its privileges and password.
