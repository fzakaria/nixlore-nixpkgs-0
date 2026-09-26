From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualisation/podman: add firewall.trustBridge option
Date: Sat, 26 Sep 2026 09:25:20 +0000
Message-ID: <518685.c5845006260@nixpkgs.nixlore.dev>
In-Reply-To: <518685@nixpkgs.nixlore.dev>
References: <518685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518685#issuecomment-5845006260
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing on scope.

The behavior this option provides is already expressible as `networking.firewall.trustedInterfaces = [ "podman0" ];` (or whatever `virtualisation.podman.defaultNetwork.settings.network_interface` names). Adding `virtualisation.podman.firewall.trustBridge` would introduce a second way to express the same firewall state, a permanent module option surface, and two extra VM-test nodes.

I would rather document the existing setting than grow the module; reopen if a NixOS module maintainer wants the convenience option upstream.

Closing comment drafted with AI assistance (OpenCode / MiMo).
