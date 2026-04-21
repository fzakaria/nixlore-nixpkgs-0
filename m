From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Tue, 21 Apr 2026 08:48:27 +0000
Message-ID: <509615.r4146331678@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#pullrequestreview-4146331678
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

On this branch the following drivers of the following test cases fail with diagnostic errors:

```
hostname.explicitDomain
firefox-esr-140
librewolf
cosmic-autologin
matrix-appservice-irc
firefox-beta
i18n
firefox-esr
hostname.noExplicitDomain
forgejo.mysql
podman-tls-ghostunnel
forgejo.postgres
cosmic
searx
forgejo.sqlite3
ghostunnel
miriway
taskchampion-sync-server
forgejo-lts.postgres
musescore
turbovnc-headless-server
forgejo-lts.mysql
tinywl
cosmic-noxwayland
cloud-init-hostname
mpd
wpa_supplicant.bssidGuard
forgejo-lts.sqlite3
wpa_supplicant.legacy
cloud-init
haproxy
sane
wpa_supplicant.basic
firefox
ipv6
cups-pdf
syncthing-many-devices
wpa_supplicant.mixedUsingSae
cosmic-autologin-noxwayland
marytts
wpa_supplicant.mixedUsingWpa2
amazon-init-shell
ghostunnel-modular
systemd-analyze
wpa_supplicant.saeOnly
firefox-devedition
scion-freestanding-deployment
miracle-wm
systemd-capsules
goupile
```

While there are some already-broken outliers, most of the samples from this group are OK on a branch without this change. This is far too much to merge this now.
