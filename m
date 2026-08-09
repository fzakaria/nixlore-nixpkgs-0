From: "whananaki" <whananaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update widevine-cdm aarch64 version to use official aarch64 Linux binary now that Google Chrome officially supports aarch64 Linux
Date: Sun, 09 Aug 2026 23:04:46 +0000
Message-ID: <550933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550933
X-GitHub-Login: whananaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Google Chrome now officially supports aarch64 Linux as of a few weeks ago (.dev and .rpm can be downloaded) and it comes bundled with widevine so this must mean that Google has finally released an official widevine binary for aarch64 Linux.

The current widevine-cdm aarch64 package uses the AsahiLinux/widevine-installer repo which itself extracts a widevine binary from a aarch64 ChromeOS image which does work but isn’t ideal.

I would expect that we can now update the widevine-cdm nixpkg so that the aarch64 derivation gets the widevine binary from direct download link like the x86_64 version of the package does.

However this will need to be determined by someone that knows how to work out the specific Google url needed to download the aarch64 Linux version of widevine from Google’s servers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550933
