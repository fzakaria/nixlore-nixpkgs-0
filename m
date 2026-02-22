From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs.config: make use of the module defined in config.nix
Date: Sun, 22 Feb 2026 15:09:24 +0000
Message-ID: <489889.c3941158306@nixpkgs.nixlore.dev>
In-Reply-To: <489889@nixpkgs.nixlore.dev>
References: <489889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489889#issuecomment-3941158306
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2 options added here match the previous default values of `x: {}` used in:

https://github.com/NixOS/nixpkgs/blob/0b721ad32a9465ab7ff1a37d60d9b5fc3310acc5/pkgs/development/interpreters/perl/interpreter.nix#L24

and 

https://github.com/NixOS/nixpkgs/blob/0b721ad32a9465ab7ff1a37d60d9b5fc3310acc5/pkgs/top-level/stage.nix#L221

If there are anyother usages of thees options they are missusing this config option.
