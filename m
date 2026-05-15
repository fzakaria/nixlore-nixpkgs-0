From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: don't restart niri.service on switch
Date: Fri, 15 May 2026 11:20:03 +0000
Message-ID: <519740.c4459302623@nixpkgs.nixlore.dev>
In-Reply-To: <519740@nixpkgs.nixlore.dev>
References: <519740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4459302623
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, you use the upstream niri overlay, and that triggers an issue with our nixpkgs systemd logic that detects when to turn units into dropins. Quick fix for now is to make this a dropin explicitly, I'll put up a PR.
