From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/crowdsec: add NixOS test
Date: Thu, 25 Jun 2026 16:02:31 +0000
Message-ID: <535319.patch.854a06653a92@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319/commits/854a06653a9282ffe9c39624d68628647dd21e1f
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |     1 +
 nixos/tests/crowdsec/data/cloudflare/ips-v4   |    15 +
 nixos/tests/crowdsec/data/cloudflare/ips-v6   |     0
 .../crowdsec/data/geolite/GeoLite2-ASN.mmdb   |     0
 .../crowdsec/data/geolite/GeoLite2-City.mmdb  |     0
 nixos/tests/crowdsec/data/hub/.index.json     | 39785 ++++++++++++++++
 nixos/tests/crowdsec/data/hub/README.md       |     7 +
 nixos/tests/crowdsec/default.nix              |     5 +
 nixos/tests/crowdsec/full.nix                 |   297 +
 nixos/tests/crowdsec/simple.nix               |    50 +
 10 files changed, 40160 insertions(+)
 create mode 100644 nixos/tests/crowdsec/data/cloudflare/ips-v4
 create mode 100644 nixos/tests/crowdsec/data/cloudflare/ips-v6
 create mode 100644 nixos/tests/crowdsec/data/geolite/GeoLite2-ASN.mmdb
 create mode 100644 nixos/tests/crowdsec/data/geolite/GeoLite2-City.mmdb
 create mode 100644 nixos/tests/crowdsec/data/hub/.index.json
 create mode 100644 nixos/tests/crowdsec/data/hub/README.md
 create mode 100644 nixos/tests/crowdsec/default.nix
 create mode 100644 nixos/tests/crowdsec/full.nix
 create mode 100644 nixos/tests/crowdsec/simple.nix

[nixlore: this patch is 3694932 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/nixos/tests/crowdsec/data/cloudflare/ips-v4 b/nixos/tests/crowdsec/data/cloudflare/ips-v4
diff --git a/nixos/tests/crowdsec/data/cloudflare/ips-v6 b/nixos/tests/crowdsec/data/cloudflare/ips-v6
diff --git a/nixos/tests/crowdsec/data/geolite/GeoLite2-ASN.mmdb b/nixos/tests/crowdsec/data/geolite/GeoLite2-ASN.mmdb
diff --git a/nixos/tests/crowdsec/data/geolite/GeoLite2-City.mmdb b/nixos/tests/crowdsec/data/geolite/GeoLite2-City.mmdb
diff --git a/nixos/tests/crowdsec/data/hub/.index.json b/nixos/tests/crowdsec/data/hub/.index.json
diff --git a/nixos/tests/crowdsec/data/hub/README.md b/nixos/tests/crowdsec/data/hub/README.md
diff --git a/nixos/tests/crowdsec/default.nix b/nixos/tests/crowdsec/default.nix
diff --git a/nixos/tests/crowdsec/full.nix b/nixos/tests/crowdsec/full.nix
diff --git a/nixos/tests/crowdsec/simple.nix b/nixos/tests/crowdsec/simple.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/854a06653a9282ffe9c39624d68628647dd21e1f.patch
