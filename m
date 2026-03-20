From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: init at 0.4.1
Date: Fri, 20 Mar 2026 10:10:53 +0000
Message-ID: <500184.c4097002502@nixpkgs.nixlore.dev>
In-Reply-To: <500184@nixpkgs.nixlore.dev>
References: <500184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500184#issuecomment-4097002502
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Perhaps you should add the directory containing `wayland-scanner.pc'
```
I had got one error and i guess this needs to be added to `buildInputs`

- Then i get xkbcommon compile error:
```
error: ld.lld: undefined symbol: xkb_keymap_get_as_string2
```

@tazjin I wanted to try your reka package (https://code.tvl.fyi/about/tools/emacs-pkgs/reka)
May i know how did you compile river 4.1 to work?
