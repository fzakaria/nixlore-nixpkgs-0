From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 1.2.2 -> 2.0.1
Date: Thu, 13 Nov 2025 07:58:01 +0000
Message-ID: <460087.r3458167632@nixpkgs.nixlore.dev>
In-Reply-To: <460087@nixpkgs.nixlore.dev>
References: <460087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460087#pullrequestreview-3458167632
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Closing this PR. As #458941 has already landed, this PR introduces a build conflict.

```
building '/nix/store/6ihix5w7zgawz3g9gfk6h102600kis7c-lima-additional-guestagents-2.0.1-go-modules.drv'...
error: Cannot build '/nix/store/2vkv5sd3lzsiaa1sib2zj1il90qg559g-lima-2.0.1-go-modules.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qfyjvshlmizby4pja6jya9kgz0182n4f-lima-2.0.1-go-modules
       Last 5 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/790sndyqfg43v2nv5q4gnlb7ff6bcrm3-source
       > source root is source
       > Running phase: patchPhase
       > substituteStream() in derivation lima-2.0.1-go-modules: ERROR: pattern /usr/bin/pkill doesn't match anything in file 'pkg/networks/usernet/recoincile.go'
       For full logs, run:
         nix log /nix/store/2vkv5sd3lzsiaa1sib2zj1il90qg559g-lima-2.0.1-go-modules.drv
copying path '/nix/store/q8sz3rb2xqaw24n8yjmv2b29k6yi6qji-libadwaita-1.8.0' from 'https://cache.nixos.org/'...
copying path '/nix/store/i5pfhdnxjl3wp7w728jns8dmxv15wzpq-zenity-4.2.1' from 'https://cache.nixos.org/'...
copying path '/nix/store/9p5h6imkwdn6bw4d7ibbvsmisa2hwczp-sdl3-3.2.26-lib' from 'https://cache.nixos.org/'...
copying path '/nix/store/ih47pg3dxdslvjy804bl9azk12jjqf58-sdl2-compat-2.32.58' from 'https://cache.nixos.org/'...
copying path '/nix/store/bb25m52bcc0z1pl3w5izxz8zjwvvsxb1-SDL2_image-2.8.8' from 'https://cache.nixos.org/'...
copying path '/nix/store/n3fqsnjll5j5hwl0ywmhcvih3zy0wqap-qemu-10.1.2' from 'https://cache.nixos.org/'...
error: Cannot build '/nix/store/svbnf4kli2q3m8pi60h459rnqxrkphrf-lima-2.0.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b1prlcd7mj93a8k7lm1ad90a8pijmg5g-lima-2.0.1
```
