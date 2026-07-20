From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbit-manage: init module
Date: Mon, 20 Jul 2026 19:32:47 +0000
Message-ID: <495731.c5026362198@nixpkgs.nixlore.dev>
In-Reply-To: <495731@nixpkgs.nixlore.dev>
References: <495731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495731#issuecomment-5026362198
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the [Modular Services doc in NixOS Manual](https://nixos.org/manual/nixos/stable/#modular-services).

In short, move the module under the pkgs/by-name/qb/qbit-manage directory as `service.nix` and make it `qbit-manage.passthru.services.default` (considering that there's only one module).

You can search for other such `service.nix` in Nixpkgs.
