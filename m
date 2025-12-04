From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add an option to select chromium package
Date: Thu, 04 Dec 2025 03:14:29 +0000
Message-ID: <467713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467713
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Within the `programs.chromium.` options there is no option to select another chromium package

Adding the `programs.chromium.package` option with `pkgs.chromium` as default would allow users to select alternative packages like `pkgs.ungoogled-chromium`

[This feature has been missing for a long time](https://discourse.nixos.org/t/howto-kinda-declaratively-install-extensions-for-ungoogled-chromium/13376)

@networkException @emilylange

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467713
