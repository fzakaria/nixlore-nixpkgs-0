From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easyeffects: crashes when it opens file picker
Date: Fri, 05 Dec 2025 14:37:34 +0000
Message-ID: <467263.c3617186736@nixpkgs.nixlore.dev>
In-Reply-To: <467263@nixpkgs.nixlore.dev>
References: <467263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467263#issuecomment-3617186736
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not fix :(

```
(easyeffects:4358): GLib-GIO-ERROR **: 16:35:39.583: Settings schema 'org.gtk.Settings.FileChooser' is not installed
fish: Job 1, 'easyeffects' terminated by signal SIGTRAP (Trace or breakpoint trap)
~ took 4s
$ easyeffects --version
easyeffects 8.0.6
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`
```
