From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Mon, 26 Jan 2026 23:02:54 +0000
Message-ID: <484191.c3802172359@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3802172359
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine is:

```
KEYMAP=fr-latin9
FONT=eurlatgg
```

I tries with and without useXkbConfig and got the same behaviour.

On arch linux I have to set KeyMapToggle="euro2" to have this:

```
KEYMAP=fr-latin9
FONT=eurlatgr
XKBLAYOUT=fr
KEYMAP_TOGGLE=euro2
XKBMODEL=pc105
XKBVARIANT=latin9
XKBOPTIONS=terminate:ctrl_alt_bksp
```

but the option does not exist on nixos.

ctrl+d doesn't work too. (Need XKBOPTIONS I think)
