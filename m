From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Sat, 29 Nov 2025 18:50:34 +0000
Message-ID: <466042.c3591865885@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#issuecomment-3591865885
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the user would then usually want to install slimevr into their `environment.systemPackages` to interact with it

We could also just do that here :D I assume that it wouldn't increase the closure size substantially and it's common practice to install client tools along services anyway
