From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 01 Jun 2026 13:18:16 +0000
Message-ID: <523332.c4592952161@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4592952161
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`${pkgs.gdm}/share` is already part of `config.services.displayManager.generic.environment.XDG_DATA_DIRS`:
https://github.com/NixOS/nixpkgs/blob/51d3e39639350785a0eca8fe73037a825cedb23f/nixos/modules/services/display-managers/gdm.nix#L233-L241

(and thus, it should already appear in the rendered `gdm-launch-environment-env-conf`)
