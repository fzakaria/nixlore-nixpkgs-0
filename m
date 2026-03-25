From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 49.4 -> 50.0
Date: Wed, 25 Mar 2026 22:59:46 +0000
Message-ID: <501286.c4130371043@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286#issuecomment-4130371043
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yay, this PR builds for me now!
a few more commits from my side, to also get `services.gnome.games.enable` to work: https://github.com/vitorpavani/nixpkgs/compare/97026f64d938535bc5b5501f238312d1f52a41dc...968ad0858b02b5abff32d4d512eb6cdc8c8666ec

edit: I'm also building x86_64-linux now, building `gtk-frdp` is still flaky for me, downloading from the GNOME GitLab seems to break, even outside nix-build:
```
trying https://gitlab.gnome.org/api/v4/projects/GNOME%2Fgtk-frdp/repository/archive.tar.gz?sha=5351db944c9df7bac071be8dc7398aed23fc57ca
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
100    169 100    169   0      0     30      0   00:05   00:05             30
100  27638 100  27638   0      0   4808      0   00:05   00:05              0
unpacking source archive /build/archive.tar.gz?sha=5351db944c9df7bac071be8dc7398aed23fc57ca

gzip: stdin: unexpected end of file
tar: Unexpected EOF in archive
tar: Unexpected EOF in archive
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /build/archive.tar.gz?sha=5351db944c9df7bac071be8dc7398aed23fc57ca
```
