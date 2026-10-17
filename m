From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 2.5.12 -> 2.5.13
Date: Sat, 17 Oct 2026 22:20:46 +0000
Message-ID: <575176.c6242136132@nixpkgs.nixlore.dev>
In-Reply-To: <575176@nixpkgs.nixlore.dev>
References: <575176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575176#issuecomment-6242136132
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575176`
Commit: `9d9b01c8d39597bedc1714a9be8af47df67c4201`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- thermald

---

thermald
<pre>make[2]: Nothing to be done for &#x27;install-exec-am&#x27;.
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/mkdir -p &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/share/dbus-1/system.d&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/install -c -m 644 org.freedesktop.thermald.conf &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/share/dbus-1/system.d&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/mkdir -p &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/share/dbus-1/system-services&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/install -c -m 644 org.freedesktop.thermald.service &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/share/dbus-1/system-services&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/mkdir -p &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/etc/systemd/system&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/install -c -m 644 thermald.service &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/etc/systemd/system&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/mkdir -p &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/etc/thermald&#x27;
 /nix/store/cb987zkxvsv0490753ilrvn5yk7ylgxi-coreutils-9.12/bin/install -c -m 644 thermal-cpu-cdev-order.xml thermald-features.xml &#x27;/nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/etc/thermald&#x27;
make[2]: Leaving directory &#x27;/build/source/data&#x27;
make[1]: Leaving directory &#x27;/build/source/data&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13
shrinking /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/sbin/thermald
checking for references to /build/ in /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13...
gzipping man pages under /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/share/man/
moving /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/sbin/* to /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/bin
patching script interpreter paths in /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13
stripping (with command strip and flags -S -p) in /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/bin /nix/store/p5ilb0d4sh7mbhlv97a97dx66xi6k64c-thermald-2.5.13/sbin</pre>
