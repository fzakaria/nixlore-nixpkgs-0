From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 26 Mar 2026 22:13:28 +0000
Message-ID: <446307.c4138670802@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4138670802
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Error: cscli hubtest list: unable to load hubtest: can't find crowdsec binary: exec: "crowdsec": executable file not found in $PATH

This seems to be a tricky one to solve because simply adding the `crowdsec` to the `systemPackages` didn't solve the problem for me.
