From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plover: fix crashes, move to `python3Packages`, and expose under pkgs/by-name
Date: Sun, 26 Apr 2026 21:47:15 +0000
Message-ID: <512484.c4323074351@nixpkgs.nixlore.dev>
In-Reply-To: <512484@nixpkgs.nixlore.dev>
References: <512484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512484#issuecomment-4323074351
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fcitx5 is an input method framework, which I use day-to-day to switch between QWERTY, Dvorak, and Chewing input method (for Mandarin).

Interesting. Plover 5 should have detected that and used it. Can you test plover 5 specifically?

Next, troubleshooting plugins, I tried installing `plover-lapwing-aio` on both `plover_5` and `python3Packages.plover_5`` and got

```
/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13: Error while finding module specification for 'plover.plugins_manager.pip_wrapper' (ModuleNotFoundError: No module named 'plover')
```

This is probably the next thing we want to get working.
