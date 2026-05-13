From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: onionbalance via `services.tor`
Date: Wed, 13 May 2026 12:14:44 +0000
Message-ID: <519771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519771
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please refer to:
 - https://onionservices.torproject.org/apps/base/onionbalance/
 - https://github.com/NixOS/nixpkgs/blob/d3f23ab7ff313cc7fd556c19c9e401bde2855ddb/pkgs/by-name/on/onionbalance/package.nix

I would like to use Onionbalance on NixOS. My suggestion would be `services.tor.relay.onionbalance` or similar (in addition to [`services.tor.relay.onionServices`](https://search.nixos.org/options?channel=25.11&query=services.tor#show=option%253Aservices.tor.enable) to generate [Onionbalance configuration](https://onionservices.torproject.org/apps/base/onionbalance/config/) and of course a systemd service unit to run it.

Maintainers: @ForgottenBeast @ju1m

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519771
