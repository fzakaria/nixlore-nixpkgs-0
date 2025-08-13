From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Wed, 13 Aug 2025 07:51:00 +0000
Message-ID: <432917.c3182612964@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3182612964
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our tool is a very thin wrapper over libfdt, and their tools don't actually do what we want, which is check compatible strings and apply overlays in bulk. The whole `__overrides__` thing is a vendor-ism that upstream has explicitly said they will not support ever, so I don't think we should either.
