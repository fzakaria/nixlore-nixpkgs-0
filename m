From: "i-am-called-glitchy" <i-am-called-glitchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Panics because of a bad touchpad
Date: Mon, 21 Jul 2025 23:43:16 +0000
Message-ID: <427013.c3099947493@nixpkgs.nixlore.dev>
In-Reply-To: <427013@nixpkgs.nixlore.dev>
References: <427013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427013#issuecomment-3099947493
X-GitHub-Login: i-am-called-glitchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jul 22 00:41:21 gbox kernel: psmouse serio1: bad data from KBC - timeout bad parity
Jul 22 00:41:21 gbox kernel: psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
Jul 22 00:41:21 gbox kernel: psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
Jul 22 00:41:21 gbox kernel: psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
Jul 22 00:41:21 gbox kernel: psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
Jul 22 00:41:21 gbox kernel: psmouse serio1: TouchPad at isa0060/serio1/input0 - driver resynced.
Jul 22 00:41:21 gbox kernel: psmouse serio1: bad data from KBC - timeout bad parity
Jul 22 00:41:32 gbox kernel: psmouse serio1: TouchPad at isa0060/serio1/input0 lost synchronization, throwing 5 bytes away.
Jul 22 00:41:32 gbox kernel: psmouse serio1: resync failed, issuing reconnect request
Jul 22 00:41:33 gbox kernel: psmouse serio1: synaptics: queried max coordinates: x [..5712], y [..4780]
Jul 22 00:41:33 gbox kernel: psmouse serio1: synaptics: queried min coordinates: x [1232..], y [1074..]
Jul 22 00:41:34 gbox kernel: psmouse serio1: synaptics: failed to switch guest protocol
Jul 22 00:41:34 gbox kernel: psmouse serio3: Failed to enable mouse on synaptics-pt/serio0
Jul 22 00:41:34 gbox kernel: psmouse serio1: Failed to enable mouse on isa0060/serio1
Jul 22 00:42:16 gbox systemd[1125]: Started Konsole - Terminal.
```
hmm i think it might not be allright actually, already early signs of screwups
