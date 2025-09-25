From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Thu, 25 Sep 2025 11:40:43 +0000
Message-ID: <445812.rc2378802243@nixpkgs.nixlore.dev>
In-Reply-To: <445812.rc2378719330@nixpkgs.nixlore.dev>
References: <445812@nixpkgs.nixlore.dev> <445812.rc2378719330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445812#discussion_r2378802243
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix

Hi,

Is building correctly on my side :
```
./result/bin/mautrix-signal --help
mautrix-signal - A Matrix-Signal puppeting bridge.

Usage:
  mautrix-signal [-hgvn] [-c <path>] [-r <path>]

Application options:
  -c, --config                    The path to your config file.
  -e, --generate-example-config   Save the example config to the config path and quit.
  -n, --no-update                 Don't save updated config to disk.
  -r, --registration              The path where to save the appservice registration.
  -g, --generate-registration     Generate registration and quit.
  -v, --version                   View bridge version and quit.
  --version-json                  Print a JSON object representing the bridge version and quit.
  --ignore-unsupported-database   Run even if the database schema is too new
  --ignore-foreign-tables         Run even if the database contains tables from other programs (like Synapse)
  --ignore-unsupported-server     Run even if the Matrix homeserver is outdated

Help options:
  -h, --help                      Show this help page.

```
But if is needed to revert libsignal-ffi is ok for me.

Best Regards
