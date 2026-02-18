From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.plasma-nm: does not find prison
Date: Wed, 18 Feb 2026 18:30:52 +0000
Message-ID: <491818.c3922463276@nixpkgs.nixlore.dev>
In-Reply-To: <491818@nixpkgs.nixlore.dev>
References: <491818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491818#issuecomment-3922463276
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors are unrelated. Are you using the iwd networkmanager backend? NM can't extract plain text secrets from that, so there is no QR code.
