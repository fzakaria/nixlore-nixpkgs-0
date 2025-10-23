From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update arcan
Date: Thu, 23 Oct 2025 19:47:29 +0000
Message-ID: <436263.c3438847718@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263#issuecomment-3438847718
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @suhr I am getting an SSL error while fetching from `chiselapp.com`, can you look into it?

Interesting, it still works for me:

```console
nixpkgs ❯ nix build .#arcan.src --rebuild -L
fossil-archive> Cloning Fossil https://chiselapp.com/user/letoram/repository/arcan [152a24d5193c169a25e07ec0994dd0bf3e60afdb2016090cb1e73d2f78ce3a8d] into /nix/store/nfdv9jld3pgsnhk71scck7i3i2y12na7-fossil-archive
fossil-archive> Round-trips: 10   Artifacts sent: 0  received: 25830
fossil-archive> Clone done, wire bytes sent: 2882  received: 53443620  remote: 2607:f1c0:800:8902:68e8:7a3f:2812:3fc0
fossil-archive> Rebuilding repository meta-data...
fossil-archive>   100.0% complete...
fossil-archive> Extra delta compression... 43 deltas save 695,307 bytes
fossil-archive> Vacuuming the database...
fossil-archive> project-id: ad07d31a662232b3cba26dca2847b2828ec3a57f
fossil-archive> server-id:  f003e9ac5f7f5de16a08e64d98a74828d99f4c68
fossil-archive> admin-user: nobody (password is "zKFy38Ae6X")
fossil-archive> /nix/store/nfdv9jld3pgsnhk71scck7i3i2y12na7-fossil-archive ~
fossil-archive> Pull from https://chiselapp.com/user/letoram/repository/arcan
fossil-archive> Round-trips: 1   Artifacts sent: 0  received: 0
fossil-archive> Pull done, wire bytes sent: 335  received: 2435  remote: 2607:f1c0:800:8902:68e8:7a3f:2812:3fc0
fossil-archive> .fossil-settings/ignore-glob
fossil-archive> .gitignore
...
```
