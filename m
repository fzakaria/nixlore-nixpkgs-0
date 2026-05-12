From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraftServers: move to by-name
Date: Tue, 12 May 2026 23:30:35 +0000
Message-ID: <512168.r4276959288@nixpkgs.nixlore.dev>
In-Reply-To: <512168@nixpkgs.nixlore.dev>
References: <512168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512168#pullrequestreview-4276959288
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per [pkgs/by-name/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md), "[t]he return value [of each package.nix] must be a derivation". Even if it "works" (and I haven't tested myself) to have non-derivation return values, it breaks assumptions of nixpkgs-vet and the merge bot to have non-derivation package.nix return values, and doing so is also contrary to the design in NixOS/rfcs#140.

You need NixOS/rfcs#197, I think.
