From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: Expose systemd service settings in module
Date: Wed, 10 Sep 2025 16:04:28 +0000
Message-ID: <436224.c3275598972@nixpkgs.nixlore.dev>
In-Reply-To: <436224@nixpkgs.nixlore.dev>
References: <436224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436224#issuecomment-3275598972
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel the interface to change these options (ie using systemd.services.<name>) is unintuitive and potentially subject to breakage if the module ever decided to change the name of the main systemd service (for template instantiation for eg).

It'd be great to see a `.serviceConfig` and co options exposed directly on `services.k3s` which were then merged with the module internal configs.
