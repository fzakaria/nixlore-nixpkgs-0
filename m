From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PhotoPrism module could expose EnvironmentFile= option
Date: Sun, 03 May 2026 15:59:10 +0000
Message-ID: <516145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516145
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PhotoPrism primarily uses [environment variables](https://docs.photoprism.app/getting-started/config-options/) for configuration.

An increasing number of NixOS Modules use an `environmentFile =` option to pass secrets directly to a Systemd service without needing to write sensitive data to the Nix Store. I think this would be a very welcome contribution for PhotoPrism as well.

The Pocket ID module serves as a good example: https://github.com/NixOS/nixpkgs/blob/15f4ee454b1dce334612fa6843b3e05cf546efab/nixos/modules/services/security/pocket-id.nix#L49-L64

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516145
