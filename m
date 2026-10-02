From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr: also cache with rocmSupport = true
Date: Fri, 02 Oct 2026 09:23:08 +0000
Message-ID: <569115.r5390193122@nixpkgs.nixlore.dev>
In-Reply-To: <569115@nixpkgs.nixlore.dev>
References: <569115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569115#pullrequestreview-5390193122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should not be in `release-cuda.nix` I guess.
Also, this file is not used for caching ATM (or maybe by Flox).
Jobsets for https://hydra.nixos-cuda.org are defined in https://github.com/nixos-cuda/hydra-jobsets.
