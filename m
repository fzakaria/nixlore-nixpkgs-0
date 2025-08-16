From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix structuredExtraConfig
Date: Sat, 16 Aug 2025 16:09:55 +0000
Message-ID: <431115.c3193760320@nixpkgs.nixlore.dev>
In-Reply-To: <431115@nixpkgs.nixlore.dev>
References: <431115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431115#issuecomment-3193760320
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I think this just broke my nixos-25.05 system (using `extraStructuredConfig`).

`extraStructuredConfig` is still the documented attribute name in 25.05: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/system/boot/kernel.nix#L91

If this attribute is being renamed, why wasn't there an announcement on the breaking changes thread on discourse, or release notes anywhere? And even if breaking unstable is okay, I definitely don't think 25.05 should have been updated.
