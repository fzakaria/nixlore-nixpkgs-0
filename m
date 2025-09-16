From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: add unix socket support
Date: Tue, 16 Sep 2025 18:45:04 +0000
Message-ID: <440968.c3299936117@nixpkgs.nixlore.dev>
In-Reply-To: <440968@nixpkgs.nixlore.dev>
References: <440968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440968#issuecomment-3299936117
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like a good change. Would it make sense to also adjust the NixOS module?
> 
> https://github.com/NixOS/nixpkgs/blob/58568312ddad2efeee9ae70e2f3ab46948b4b203/nixos/modules/services/web-apps/keycloak.nix#L431-L432
> 
> `createLocally` is a default that results in `db-url-host=localhost` & `db-url-port=5432` without any further user config.

That makes absolutely sense! However, I can't do that currently, as I have no NixOS instance running - I'm using Nixpkgs to create my own s6-based services on top of it.
