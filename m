From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 07:09:49 +0000
Message-ID: <516017.c4365626284@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4365626284
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Feyorsh

I am indeed getting the same issue with `nethack-x11`, however I am also running Wayland as you are.

```
Warning: Cannot convert string "-*-fixed-medium-*-*-*-15-*-*-*-*-*-*-*" to type FontStruct
X Error: code 15 (BadName (named color or font does not exist)), request 45, minor 0, serial 68
Program initialization has failed.
To report this error, contact root or games.
X Error
  Generating more information you may report:

[00] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(NH_panictrace_libc+0x47) [0x5f9cc6f20fc7]
[01] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(NH_abort+0x8c) [0x5f9cc6e0ba0c]
[02] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(panic+0x1f7) [0x5f9cc6e0bea7]
[03] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(+0x327516) [0x5f9cc6ffe516]
[04] /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib/libX11.so.6(_XError+0x13c) [0x7f31e30d7a4c]
[05] /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib/libX11.so.6(+0x4a110) [0x7f31e30d4110]
[06] /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib/libX11.so.6(+0x4a1dd) [0x7f31e30d41dd]
[07] /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib/libX11.so.6(_XReply+0x210) [0x7f31e30d5450]
[08] /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib/libX11.so.6(+0x284e9) [0x7f31e30b24e9]
[09] /nix/store/5m91jqg1526jzsahrgmd37k4ml3nc5l4-libx11-1.8.13/lib/libX11.so.6(XQueryFont+0x95) [0x7f31e30b2e95]
[10] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(create_map_window+0x97c) [0x5f9cc700575c]
[11] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(X11_init_nhwindows+0x7de) [0x5f9cc7000dae]
[12] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(main+0x26d) [0x5f9cc6d6d43d]
[13] /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(+0x2b285) [0x7f31e2c2b285]
[14] /nix/store/fjkx1l5cnskzrqacf08z7i8z17256w0j-glibc-2.42-61/lib/libc.so.6(__libc_start_main+0x88) [0x7f31e2c2b338]
[15] /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/lib/nethackdir/nethack(_start+0x25) [0x5f9cc6d6dac5]
result/bin/nethack-x11: line 25: 22650 Aborted                    (core dumped) /nix/store/q5f7ci8rq3km6mknndp0b4acb9lh9043-nethack-x11-5.0.0/games/nethack "$@"
nethack exited abnormally, attempting to recover save file...
Cannot open level 0 for ?lock.0.
```

I'll take another look at this later today, I'm a little busy at the moment.
