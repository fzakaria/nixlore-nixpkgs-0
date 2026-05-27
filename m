From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Wed, 27 May 2026 20:32:00 +0000
Message-ID: <524488.c4558433314@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4558433314
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this configuration : https://github.com/NixOS/nixpkgs/issues/523427#issue-4509125186 and by overriding my nixpkgs version with `nix flake update nixpkgs-unstable --override-input nixpkgs-unstable github:Kalkaro/nixpkgs/steam-remove-bwrap-wrapper`;

My steam **still doesn't want to launch** (either from the terminal or from the `.desktop` entry), and this error is showing :
```console
❯ steam
/run/current-system/sw/bin/steam: line 156: /run/wrappers/bin/../bin/bwrap: Aucun fichier ou dossier de ce nom
```

In english = "No file or folder with that name"

Same problem as in https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4558054853 from @PedroHLC
