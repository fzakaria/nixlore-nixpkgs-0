From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] contact: 1.4.1 -> 1.4.3
Date: Mon, 27 Oct 2025 03:28:15 +0000
Message-ID: <456021.c3449359994@nixpkgs.nixlore.dev>
In-Reply-To: <456021@nixpkgs.nixlore.dev>
References: <456021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456021#issuecomment-3449359994
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to connect to a seeed studio D1L device but got an error:

`contact --port /dev/ttyACM0`:
```
2025-10-27 03:24:49,276 - ERROR - Unexpected error initializing interface: Timed out waiting for connection completion
2025-10-27 03:24:49,276 - CRITICAL - Fatal error initializing interface: cannot access local variable 'client' where it is not associated with a value
2025-10-27 03:24:49,276 - CRITICAL - Fatal error
Traceback (most recent call last):
  File "/nix/store/q4l6w33f5nfk3skip6kvcfgih5f975ba-contact-1.4.3/lib/python3.13/site-packages/contact/__main__.py", line 131, in start
    curses.wrapper(main)
    ~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/curses/__init__.py", line 94, in wrapper
    return func(stdscr, *args, **kwds)
  File "/nix/store/q4l6w33f5nfk3skip6kvcfgih5f975ba-contact-1.4.3/lib/python3.13/site-packages/contact/__main__.py", line 100, in main
    if interface_state.interface.localNode.localConfig.lora.region == 0:
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'localNode'
```

It might just be me but wondering if anyone else had success connecting to a device meshtastic?
