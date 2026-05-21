From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Thu, 21 May 2026 12:43:14 +0000
Message-ID: <520906.c4508362833@nixpkgs.nixlore.dev>
In-Reply-To: <520906@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#issuecomment-4508362833
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520906`
Commit: `1203eee790a1d496337dd9239e275de6292269c8`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- anytype
- anytype-heart

Log:
```
nytype-node_modules> Running phase: installPhase
copying path '/nix/store/hkg2i77ydzyym51dql6q375lnf29f17a-gtk4-4.22.4' from 'https://cache.nixos.org'
anytype-heart-0.50.4-go-modules> go: github.com/dsoprea/go-iptc@v0.0.0-20200609062250-162ae6b44feb: read "https://proxy.golang.org/github.com/dsoprea/go-iptc/@v/v0.0.0-20200609062250-162ae6b44feb.zip": http2: server sent GOAWAY and closed the connection; LastStreamID=3587, ErrCode=NO_ERROR, debug="server_shutting_down"
copying path '/nix/store/3nv9p8xjp930zq358ksim4i1vsg1gbx2-electron-41.6.1' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/47lcj5x10j64fq2961i80ppda5prj9bk-anytype-heart-0.50.4-go-modules.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qx3im7n4hpd12yhsqpcsv6nb5xs7xamg-anytype-heart-0.50.4-go-modules
       Last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/65qyn5gj8hs2rqxvs0flzz24ikc65254-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > go: github.com/dsoprea/go-iptc@v0.0.0-20200609062250-162ae6b44feb: read "https://proxy.golang.org/github.com/dsoprea/go-iptc/@v/v0.0.0-20200609062250-162ae6b44feb.zip": http2: server sent GOAWAY and closed the connection; LastStreamID=3587, ErrCode=NO_ERROR, debug="server_shutting_down"
```
However, it built correctly on the second try. Should be OK.
