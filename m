From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 29 Dec 2025 17:32:59 +0000
Message-ID: <446307.c3697105820@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3697105820
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I tried to include `DynamicUser` and I'm looking which arguments are really needed for the `serviceConfig`.
I encountered the following problem: Due to `DynamicUser` option, the `StateDirectory` is move inside a `private` directory and I don't see how the `cscli` command from the cli can create a new file in this `private` directory... but I'll keep investigating.

Thanks to this blog: https://0pointer.net/blog/dynamic-users-with-systemd.html
