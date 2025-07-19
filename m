From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Sat, 19 Jul 2025 23:24:07 +0000
Message-ID: <426765.c3092626416@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3092626416
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. **Preferred Solution:** The installer UI should provide a checkbox, "Allow insecure packages," similar to the existing one for non-free software. Selecting this would add the necessary packages detected by the hardware scan to the `nixpkgs.config.permittedInsecurePackages` list in the generated `configuration.nix`.

This part of your issue where you're asking for a different calamares behaviour is probably better posted here: https://github.com/NixOS/calamares-nixos-extensions/issues

My two cents would be that such a toggle doesn't need to be there, because it really only should be used if you really know what you're doing and if you are then you probably know how to `nixos-generate-config` and tweak that without using calamares.
