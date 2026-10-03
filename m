From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.18.0 -> 0.19.0
Date: Sat, 03 Oct 2026 14:31:32 +0000
Message-ID: <569675.c5970121112@nixpkgs.nixlore.dev>
In-Reply-To: <569675@nixpkgs.nixlore.dev>
References: <569675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569675#issuecomment-5970121112
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/q2x18zxfshp4kyy1hp3rmk0bklgarjaa-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3absvcjn5v76ld0a26iqpxvymbgc85xr-source
       Last 14 log lines:
       > structuredAttrs is enabled
       > exporting https://github.com/shadps4-emu/shadPS4.git (rev refs/tags/v.0.19.0) into /nix/store/3absvcjn5v76ld0a26iqpxvymbgc85xr-source
       > Initialized empty Git repository in /nix/store/3absvcjn5v76ld0a26iqpxvymbgc85xr-source/.git/
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > fatal: could not read Username for 'https://github.com': No such device or address
       > fatal: expected flush after ref listing
       > Unable to checkout refs/tags/v.0.19.0 from https://github.com/shadps4-emu/shadPS4.git.
       For full logs, run:
         nix log /nix/store/q2x18zxfshp4kyy1hp3rmk0bklgarjaa-source.drv

```
