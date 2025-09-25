From: "aleks-sidorenko" <aleks-sidorenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.prowlarr doesn't use dataDir option
Date: Thu, 25 Sep 2025 08:57:30 +0000
Message-ID: <445983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445983
X-GitHub-Login: aleks-sidorenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option is defined as [option.services.prowlarr.dataDir](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/servarr/prowlarr.nix#L17)
but is not used during service [start](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/servarr/prowlarr.nix#L57)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445983
