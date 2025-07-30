From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Wed, 30 Jul 2025 23:46:24 +0000
Message-ID: <429486.c3138148836@nixpkgs.nixlore.dev>
In-Reply-To: <429486@nixpkgs.nixlore.dev>
References: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486#issuecomment-3138148836
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some could-not-repro data points in case they help you narrow it down: Inkscape and svg-in-emacs work for me on current 25.05 running sway, on both x86 and aarch64.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`
```

```
Inkscape 1.4.2 (ebf0e940d0, 2025-05-08)
```

I don't have X11 or asahi environments on hand but those could be relevant factors. What sort of things changed about your setup when the breakage started? First upgrade to 25.05? New hardware? Any interesting errors in dmesg or the journal?
