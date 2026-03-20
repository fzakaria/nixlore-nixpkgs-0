From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 20 Mar 2026 21:32:19 +0000
Message-ID: <446307.c4101065466@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4101065466
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm... am I remembering that correctly that `crowdsec` is sadly trying to write into some files in `/etc`? Because if not, I could try to avoid using `/etc` per default and instead refer use only paths in `/nix/store` https://emojis.tornaxo7.de/monkaHmm.png
