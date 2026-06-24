From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/xdg/autostart: actually disable generation of autostart units"
Date: Wed, 24 Jun 2026 06:15:51 +0000
Message-ID: <533416.c4786422930@nixpkgs.nixlore.dev>
In-Reply-To: <533416@nixpkgs.nixlore.dev>
References: <533416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533416#issuecomment-4786422930
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please read the commit message of the commit you're reverting:
> 
> [65116f9](https://github.com/NixOS/nixpkgs/commit/65116f97fcc597187930ee04acc296a747f632d3)

`systemd-xdg-autostart-generator` is just one standard implementation of the XDG Autostart specification, not the only one. Desktop environments ship with their own implementations, and `dex` is another alternative. Given that, why would disabling systemd-xdg-autostart-generator equate to fully disabling XDG Autostart functionality?
