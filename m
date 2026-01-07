From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switchable-system: improve switch inhibitors
Date: Wed, 07 Jan 2026 16:51:52 +0000
Message-ID: <477800.c3719798241@nixpkgs.nixlore.dev>
In-Reply-To: <477800@nixpkgs.nixlore.dev>
References: <477800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477800#issuecomment-3719798241
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example error message:
```
       > Checking switch inhibitors...
       > Found difference in switch inhibitors:
       >
       > {
       >   "foo": {
       >     "current value": "bar",
       >     "new value": "baz"
       >   }
       > }
       >
       > The new configuration contains changes to packages that were
       > listed as switch inhibitors.
       > You probably want to run 'nixos-rebuild boot' and reboot your system.
       >
       > If you really want to switch into this configuration directly, then
       > you can set NIXOS_NO_CHECK=1 to ignore pre-switch checks.
       >
       > WARNING: doing so might cause the switch to fail or your system to become unstable.
       >
       > Pre-switch check 'switchInhibitors' failed
       > Pre-switch checks failed
```
