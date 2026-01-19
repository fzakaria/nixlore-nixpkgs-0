From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `android-studio`: doesn't work with `jetbrains.plugins.addPlugins`
Date: Mon, 19 Jan 2026 10:58:53 +0000
Message-ID: <479647.c3767723267@nixpkgs.nixlore.dev>
In-Reply-To: <479647@nixpkgs.nixlore.dev>
References: <479647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479647#issuecomment-3767723267
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the mechanism is explained here: https://github.com/NixOS/nixpkgs/blob/3507d4312b4da22fcdd8485058bdcd83807f19d3/pkgs/applications/editors/jetbrains/readme.md#how-to-use-plugins

Implementation: https://github.com/NixOS/nixpkgs/blob/3507d4312b4da22fcdd8485058bdcd83807f19d3/pkgs/applications/editors/jetbrains/plugins/default.nix

`mkJetBrainsProduct` (builder for all JetBrains IDEs, not sure if Android Studio uses this): https://github.com/NixOS/nixpkgs/blob/3507d4312b4da22fcdd8485058bdcd83807f19d3/pkgs/applications/editors/jetbrains/builder/default.nix
