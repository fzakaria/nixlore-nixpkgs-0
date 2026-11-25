From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tayga: introduce RFC42 settings option
Date: Wed, 25 Nov 2026 17:16:49 +0000
Message-ID: <591242.c7169270277@nixpkgs.nixlore.dev>
In-Reply-To: <591242@nixpkgs.nixlore.dev>
References: <591242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591242#issuecomment-7169270277
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is passing and the rename modules seem to be working:
```
evaluation warning: The option `services.tayga.wkpfStrict' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.wkpf-strict'.
evaluation warning: The option `services.tayga.log' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.log'.
evaluation warning: The option `services.tayga.mappings' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.map'.
evaluation warning: The option `services.tayga.ipv6.address' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.ipv6-addr'.
evaluation warning: The option `services.tayga.ipv4.address' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.ipv4-addr'.
evaluation warning: The option `services.tayga.wkpfStrict' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.wkpf-strict'.
evaluation warning: The option `services.tayga.log' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.log'.
evaluation warning: The option `services.tayga.mappings' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.map'.
evaluation warning: The option `services.tayga.ipv6.address' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.ipv6-addr'.
evaluation warning: The option `services.tayga.ipv4.address' defined in `/nixos/tests/tayga.nix' has been renamed to `services.tayga.settings.ipv4-addr'.
```
I would just add a release note.
