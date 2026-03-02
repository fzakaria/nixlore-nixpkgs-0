From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: 2.6.2 -> 3.1.0
Date: Mon, 02 Mar 2026 08:03:51 +0000
Message-ID: <495228.c3982771403@nixpkgs.nixlore.dev>
In-Reply-To: <495228@nixpkgs.nixlore.dev>
References: <495228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495228#issuecomment-3982771403
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This currently does not build. CC @illdefined
>
> ```
>       > Executing pythonImportsCheckPhase
>        > Check whether the following modules can be imported: pyprland pyprland.adapters pyprland.adapters.menus pyprland.command pyprland.common pyprland.ipc pyprland.plugins pyprland.plugins.experimental pyprland.plugins.expose pyprland.plugins.fetch_client_menu pyprland.plugins.interface pyprland.plugins.layout_center pyprland.plugins.lost_windows pyprland.plugins.magnify pyprland.plugins.monitors pyprland.plugins.monitors_v0 pyprland.plugins.pyprland pyprland.plugins.scratchpads pyprland.plugins.shift_monitors pyprland.plugins.shortcuts_menu pyprland.plugins.system_notifier pyprland.plugins.toggle_dpms pyprland.plugins.toggle_special pyprland.plugins.workspaces_follow_focus
>        > Traceback (most recent call last):
>        >   File "<string>", line 1, in <module>
>        >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
>        >                                   ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>        >   File "<string>", line 1, in <lambda>
>        >     import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
> ```
Did you perhaps intend to ping @iliayar?

Otherwise I’ll gladly try to support, but it might take a while with my current workload.
