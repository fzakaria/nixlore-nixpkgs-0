From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: No module named 'msgpack'
Date: Wed, 17 Sep 2025 16:31:12 +0000
Message-ID: <443794.c3303762609@nixpkgs.nixlore.dev>
In-Reply-To: <443794@nixpkgs.nixlore.dev>
References: <443794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443794#issuecomment-3303762609
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted a revert of the only calibre commit but that fails to build:

```
       > Hunk #1 succeeded at 100 (offset 1 line).
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: -j24
       > ninja: error: loading 'build.ninja': No such file or directory
       For full logs, run:
         nix log /nix/store/6m3k0nsr81wqnxp6hh0rj4izy347fhsh-calibre-8.7.0.drv
```
