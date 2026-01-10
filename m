From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Sat, 10 Jan 2026 11:35:23 +0000
Message-ID: <473273.c3732492841@nixpkgs.nixlore.dev>
In-Reply-To: <473273@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#issuecomment-3732492841
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Somehow the etc-overlay is failing after the latest changes, I'm looking into it~~

Fixed, we use nixos-init for the find-etc service even if nixos-init isn't explicitly activated, so we need the extra bootspec extension independently of whether nixos-init is enabled.
