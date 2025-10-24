From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alacritty{-graphics}: 0.15.1 -> 0.16.0
Date: Fri, 24 Oct 2025 09:29:35 +0000
Message-ID: <453142.c3442103570@nixpkgs.nixlore.dev>
In-Reply-To: <453142@nixpkgs.nixlore.dev>
References: <453142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453142#issuecomment-3442103570
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I refactored the expression so that we have separate sources and so that nix-update can update the two packages independently. So we aren't blocked anymore when the fork lags behind.
