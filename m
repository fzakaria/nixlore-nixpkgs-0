From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 20 Sep 2026 13:36:52 +0000
Message-ID: <547296.c5750143649@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5750143649
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Say I tried running your package but it doesn't seem to be working for some reasons ?
```command
$ nix run 'github:RoGreat/nixpkgs/amethyst-mod-manager'#amethyst-mod-manager
[startup] Startup paths: game handlers directory: /nix/store/qvrsw2b7gn2dx34pzf6lqfrq8ccsihbg-amethyst-mod-manager-2.5.0/lib/python3.14/site-packages/Games
[startup] Startup environment: applied names: none.
[startup] Startup diagnostics: stderr capture=ready, faulthandler=ready.
[startup] Startup configuration: path=/home/claymorwan/.config/AmethystModManager/amethyst.ini, expected schema=2.
[startup] Startup configuration: existing INI is current.
[startup] Startup display: automatic detection resolved to 1; using Qt native per-monitor scaling.
Error: nu::shell::core_dumped

  × External command core dumped
   ╭─[repl_entry #3:1:1]
 1 │ nix run 'github:RoGreat/nixpkgs/amethyst-mod-manager'#amethyst-mod-manager
   · ─┬─
   ·  ╰── core dumped with SIGSEGV (11)
   ╰────
```
