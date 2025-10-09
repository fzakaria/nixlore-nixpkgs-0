From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-utils.buildAnkiAddon: add configFile option to withConfig
Date: Thu, 09 Oct 2025 16:44:56 +0000
Message-ID: <447208.r3319803622@nixpkgs.nixlore.dev>
In-Reply-To: <447208@nixpkgs.nixlore.dev>
References: <447208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447208#pullrequestreview-3319803622
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This seems kind of specific to your use case of the ReColor add-on, and as I explained [here](https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3383891197), may not be a good solution there. The typical reason for a config file option with Nix is to support people's existing config files outside of Nix, but Anki has no config file like this. The user config is stored in `meta.json`.
