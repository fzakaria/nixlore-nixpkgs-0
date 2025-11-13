From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: crash on startup when using gpu
Date: Thu, 13 Nov 2025 12:28:49 +0000
Message-ID: <459481.c3527588031@nixpkgs.nixlore.dev>
In-Reply-To: <459481@nixpkgs.nixlore.dev>
References: <459481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459481#issuecomment-3527588031
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in https://github.com/NixOS/nixpkgs/pull/460002 - signal-desktop: 7.77.1 -> 7.78.0 (merged 3 days ago)

```
$ nix run -- nixpkgs#signal-desktop --ozone-platform=wayland
NODE_ENV production
NODE_CONFIG_DIR /nix/store/lbkhv5phc21haf5id20dx6m99l6xlnpv-signal-desktop-7.78.0/share/signal-desktop/app.asar/config
[..]
```
