From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openobserve: add support for enterprise edition
Date: Thu, 20 Aug 2026 02:34:17 +0000
Message-ID: <554540.c5350499971@nixpkgs.nixlore.dev>
In-Reply-To: <554540@nixpkgs.nixlore.dev>
References: <554540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554540#issuecomment-5350499971
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to the second response since I think I misinterpreted it.

I could understand part of your rationale. I however think that for the case of simplicity/EoU/OOB experience and a simple extension of an existing package, that this would be a worthy addition. 

I can find a handful of somewhat similar packages with varying divergences in nixpkgs already that have to undertake a simple but similar process but remain packaged within nixpkgs.

- [ooklaserver](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/oo/ooklaserver/package.nix) Other than a single unzip in `installPhase`
- [ngrok](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ng/ngrok/package.nix) Small amount of unpacking but at heart just taking a binary and installing
- [tideways-daemon](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ti/tideways-daemon/package.nix)
