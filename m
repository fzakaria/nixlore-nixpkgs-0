From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.xray: add settingsExtension option for YAML and TOML config support
Date: Wed, 09 Sep 2026 09:59:59 +0000
Message-ID: <449561.c5600025742@nixpkgs.nixlore.dev>
In-Reply-To: <449561@nixpkgs.nixlore.dev>
References: <449561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449561#issuecomment-5600025742
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master. Config validation is kept — the generated file runs through `xray -test` (`runCommandLocal`), so a bad `settings` fails the build. Added `passthru.tests`.
