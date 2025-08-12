From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent-enhanced & qbittorrent: cannot launch
Date: Tue, 12 Aug 2025 13:16:35 +0000
Message-ID: <430307.c3179303700@nixpkgs.nixlore.dev>
In-Reply-To: <430307@nixpkgs.nixlore.dev>
References: <430307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430307#issuecomment-3179303700
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also the same issue on qbittorrent

```
nix-shell -p qbittorrent                                                                                                      01:14:50 AM
this path will be fetched (8.54 MiB download, 19.97 MiB unpacked):
  /nix/store/c0z56lyz7z604l5aasprqlsjw1g9dgwx-qbittorrent-5.1.2
copying path '/nix/store/c0z56lyz7z604l5aasprqlsjw1g9dgwx-qbittorrent-5.1.2' from 'https://cache.nixos.org'...

[nix-shell:~]$ qbittorrent
qt.qpa.plugin: Could not find the Qt platform plugin "cocoa" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Abort trap: 6              qbittorrent

[nix-shell:~]$ which qbittorrent
/nix/store/c0z56lyz7z604l5aasprqlsjw1g9dgwx-qbittorrent-5.1.2/bin/qbittorrent

[nix-shell:~]$

```
