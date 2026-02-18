From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: allow specifying a config file for wivrn
Date: Wed, 18 Feb 2026 02:16:07 +0000
Message-ID: <480752.c3918111155@nixpkgs.nixlore.dev>
In-Reply-To: <480752@nixpkgs.nixlore.dev>
References: <480752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480752#issuecomment-3918111155
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like it would be better if we instead put the generated config in $out/share/wivrn/config.json instead of manually specifying it on the command-line, so that it works when not launched via systemd service, and to allow 'layered' configurations (provide a default configuration, which can then have select options overriden in the user-specific configuration file).
See https://github.com/WiVRn/WiVRn/blob/31e98fceab8ab0c50006a3dc9b284935996fb7ef/server/driver/configuration.cpp#L90
