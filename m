From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-badger: init at 1.2.0
Date: Tue, 26 Aug 2025 10:55:42 +0000
Message-ID: <436769.r3155066715@nixpkgs.nixlore.dev>
In-Reply-To: <436769@nixpkgs.nixlore.dev>
References: <436769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436769#pullrequestreview-3155066715
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final design would be something like this.

```nix
{
  lib,
  fetchTraefikPlugin,
}:

fetchTraefikPlugin {
  plugin = "badger";
  owner = "fosrl";
  version = "1.2.0";
  hash = "";

  meta = {
    description = "Traefik plugin that handles authentication for Pangolin resources";
    homepage = "https://plugins.traefik.io/plugins/676da7c6eaa878daeef9c7e9/fossorial-badger";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [
      jackr
      sigmasquadron
    ];
  };
}
```
