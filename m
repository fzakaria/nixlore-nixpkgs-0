From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi-rbw: rofi-rbw miss dependency on Typer python library.
Date: Fri, 08 Aug 2025 14:32:46 +0000
Message-ID: <431670.c3168156892@nixpkgs.nixlore.dev>
In-Reply-To: <431670@nixpkgs.nixlore.dev>
References: <431670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431670#issuecomment-3168156892
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OOp, you're right.

> Either xdotool or wtype should be automatically installed when installing rofi-rbw.

I think we should add them to `propagatedBuildInputs` in `rofi-rbw/default.nix`. That way, installing `rofi-rbw` brings in the required typing backend automatically.

Edit: I attempted to do this, but it failed.
Edit2: This is slightly the right way, but I got to check conditions for waylandSupport and x11Support
