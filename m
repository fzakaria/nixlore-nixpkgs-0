From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 31 Mar 2026 20:18:04 +0000
Message-ID: <446307.c4165240682@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4165240682
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that @rharish101 's fix solves my problem. I also added the group `systemd-journal` to fix my other problem successively.

Thank you for the confirmation. I added the options
- `services.crowdsec.readOnlyPaths` and
- `services.crowdsec.extraGroups`.
