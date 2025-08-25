From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-badger: init at 1.2.0
Date: Mon, 25 Aug 2025 14:07:31 +0000
Message-ID: <436769.c3220447224@nixpkgs.nixlore.dev>
In-Reply-To: <436769@nixpkgs.nixlore.dev>
References: <436769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436769#issuecomment-3220447224
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you plan to use this with traefik? I'm wondering if we should start a pattern of traefikPlugins since these are all just sources. I've got another plugin I've started using that could go there too. e.g. maybe it's best to build the infrastructure for declarative plugin management with nix provided sources?

I'm doing that as well. I've opened the [wip-traefik-plugins](https://github.com/NixOS/nixpkgs/tree/wip-traefik-plugins) branch so we can all push to it and then merge into `master` when we're done.
