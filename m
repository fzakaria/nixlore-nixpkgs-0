From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wordpress virualHost settings do not get used when using nginx
Date: Tue, 12 Aug 2025 02:59:26 +0000
Message-ID: <432981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432981
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using apache, the settings are merged into the apache settings
https://github.com/NixOS/nixpkgs/blob/59e69648d345d6e8fef86158c555730fa12af9de/nixos/modules/services/web-apps/wordpress.nix#L487-L491

but for nginx, they are never referenced.
https://github.com/NixOS/nixpkgs/blob/59e69648d345d6e8fef86158c555730fa12af9de/nixos/modules/services/web-apps/wordpress.nix#L569-L622

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432981
