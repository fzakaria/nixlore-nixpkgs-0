From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Sat, 31 Jan 2026 13:13:20 +0000
Message-ID: <484382.c3828492512@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3828492512
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, this is problematic: the unprivileged patch moves the location of the socket dir, so enableHardening = false will break wpa_cli and wpa_gui. That's why I wasn't doing it.

This would be fixed by also making the path in the config depending on the toggle, no? I don't use `userControlled` fwiw. My take is that disabling hardening should ... disable hardening, including all the changes that were made to enable it.
