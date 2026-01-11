From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sun, 11 Jan 2026 17:51:03 +0000
Message-ID: <473273.r3648169536@nixpkgs.nixlore.dev>
In-Reply-To: <473273@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#pullrequestreview-3648169536
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we use nixos-init for the find-etc service even if nixos-init isn't explicitly activated, so we need the extra bootspec extension independently of whether nixos-init is enabled.

This effectively makes the systemd initrd depend on bootspec now. Since the systemd-boot builder already depends on bootspec, however, this is fine IMO.
