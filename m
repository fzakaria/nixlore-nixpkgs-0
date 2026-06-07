From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwarden-desktop: Refusing to evaluate with Electron version 39.8.10 is EOL
Date: Sun, 07 Jun 2026 12:15:37 +0000
Message-ID: <529107.c4642497514@nixpkgs.nixlore.dev>
In-Reply-To: <529107@nixpkgs.nixlore.dev>
References: <529107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529107#issuecomment-4642497514
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary workaround:
```nix
users.users.himura.packages = (with pkgs; [
  (bitwarden-desktop.override {
    electron_39 = electron_40;
  })
]
```
UPD: won't build `ERROR: electron version mismatch`, @Crazzygamerr please share how you did an override?
