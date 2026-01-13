From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdmap: missing non-obvious runtime dependencies on GSettings
Date: Tue, 13 Jan 2026 04:03:32 +0000
Message-ID: <476512.c3741811152@nixpkgs.nixlore.dev>
In-Reply-To: <476512@nixpkgs.nixlore.dev>
References: <476512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476512#issuecomment-3741811152
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck.  Here's what I see:

```bash
[anadon@puttimon:~]$ gdmap

(gdmap:2742218): Gtk-CRITICAL **: 23:02:08.264: gtk_window_set_default_icon: assertion 'GDK_IS_PIXBUF (icon)' failed
** Message: 23:02:08.462: No such file or directory

(gdmap:2742218): GLib-GIO-ERROR **: 23:02:12.639: No GSettings schemas are installed on the system
Trace/breakpoint trap      (core dumped) gdmap

[anadon@puttimon:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05pre925861.ffbc9f8cbaac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/fqvnc34i48n0slskf1jypagq66dqffyl-nixpkgs/nixpkgs`
```
