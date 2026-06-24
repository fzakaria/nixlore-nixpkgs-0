From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/xdg/autostart: actually disable generation of autostart units"
Date: Wed, 24 Jun 2026 06:39:21 +0000
Message-ID: <533416.c4786573623@nixpkgs.nixlore.dev>
In-Reply-To: <533416@nixpkgs.nixlore.dev>
References: <533416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533416#issuecomment-4786573623
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu Your original goal was to fix #380166, wasn’t it? That’s why I never opposed removing "/etc/xdg" from `environment.pathsToLink`, even though it caused quite a lot of breakages.
