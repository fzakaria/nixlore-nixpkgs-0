From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.optimise: cleanups
Date: Tue, 21 Oct 2025 15:48:27 +0000
Message-ID: <453638.c3427356683@nixpkgs.nixlore.dev>
In-Reply-To: <453638@nixpkgs.nixlore.dev>
References: <453638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453638#issuecomment-3427356683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the test rebuilds are triggered because the unit no longer exists when automatic/enable is off. I think that was added to manually start it but not sure if we really need that.
